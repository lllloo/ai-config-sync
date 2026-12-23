#!/usr/bin/env python3
import json
import os
import re
import subprocess
import sys


def format_reset(seconds: int | float | None) -> str:
    if seconds is None or seconds < 0:
        return ""
    total = int(seconds)
    days, rem = divmod(total, 86400)
    hours, rem = divmod(rem, 3600)
    mins = rem // 60
    if days > 0:
        return f"({days}d{hours}h)"
    if hours > 0:
        return f"({hours}h{mins}m)"
    return f"({mins}m)"


def bucket_meta(name: str) -> tuple[int, str, int, str]:
    lower = name.lower()
    if "gemini" in lower:
        group_order, group_label = 0, "G"
    elif any(k in lower for k in ("claude", "anthropic", "3p", "third_party", "third-party")):
        group_order, group_label = 1, "C"
    else:
        head = lower.split("-")[0].split("_")[0]
        if head in ("weekly", "7d", "5h", "five"):
            head = ""
        group_order, group_label = 2, head or name

    if "5h" in lower or "five_hour" in lower or "five-hour" in lower:
        window_order = 0
    elif "weekly" in lower or "7d" in lower:
        window_order = 1
    else:
        window_order = 2

    return (group_order, group_label, window_order, lower)


def short_model(name: str) -> str:
    s = name.strip()
    if not s:
        return ""
    s = re.sub(r"^Gemini\s+", "G ", s, flags=re.IGNORECASE)
    s = re.sub(r"^Claude\s+(?=(?:Opus|Sonnet|Haiku)\b)", "", s, flags=re.IGNORECASE)
    s = re.sub(r"^Claude\s+", "C", s, flags=re.IGNORECASE)
    effort_map = {
        "low": "L",
        "medium": "M",
        "high": "H",
        "minimal": "Min",
        "thinking": "T",
    }
    s = re.sub(
        r"\(([^()]+)\)",
        lambda m: f"({effort_map.get(m.group(1).strip().lower(), m.group(1).strip())})",
        s,
    )
    return s


def get_git_info(cwd: str) -> str:
    if not cwd or not os.path.isdir(cwd):
        return ""
    try:
        r = subprocess.run(
            ["git", "-C", cwd, "symbolic-ref", "--short", "HEAD"],
            capture_output=True,
            text=True,
            timeout=0.5,
        )
        branch = r.stdout.strip() if r.returncode == 0 else ""
        if not branch:
            r2 = subprocess.run(
                ["git", "-C", cwd, "rev-parse", "--short", "HEAD"],
                capture_output=True,
                text=True,
                timeout=0.5,
            )
            if r2.returncode != 0:
                return ""
            branch = r2.stdout.strip()
        if not branch:
            return ""
        st = subprocess.run(
            ["git", "-C", cwd, "status", "--porcelain"],
            capture_output=True,
            text=True,
            timeout=0.5,
        )
        dirty = bool(st.stdout.strip()) if st.returncode == 0 else False
        mark = "*" if dirty else "✓"
        return f"🌿 {branch} {mark}"
    except Exception:
        return ""


def main() -> None:
    try:
        data = json.load(sys.stdin)
    except Exception:
        print("N/A")
        return

    parts: list[str] = []

    model_obj = data.get("model")
    if isinstance(model_obj, dict):
        model_name = model_obj.get("display_name") or model_obj.get("id") or ""
    elif isinstance(model_obj, str):
        model_name = model_obj
    else:
        model_name = ""

    cwd = (data.get("workspace") or {}).get("current_dir") or data.get("cwd") or ""

    head_bits: list[str] = []
    if model_name:
        head_bits.append(short_model(model_name))
    if cwd:
        folder = os.path.basename(cwd.rstrip("/\\")) or cwd
        head_bits.append(f"📁 {folder}")
    if head_bits:
        parts.append(" ".join(head_bits))

    git_info = get_git_info(cwd)
    if git_info:
        parts.append(git_info)

    # 百分比一律顯示已使用量（來源給的是剩餘量，以 100 減去）
    ctx = (data.get("context_window") or {}).get("remaining_percentage")
    if ctx is not None:
        parts.append(f"{min(100, max(0, round(100 - ctx)))}% ctx")

    quota = data.get("quota") or {}
    grouped: dict[tuple[int, str], list[tuple[int, str, str]]] = {}
    for bucket, info in quota.items():
        if not isinstance(info, dict) or info.get("disabled"):
            continue
        reset_str = format_reset(info.get("reset_in_seconds"))
        frac = info.get("remaining_fraction")
        amt = info.get("remaining_amount")
        if frac is not None:
            val = f"{min(100, max(0, round((1 - frac) * 100)))}%{reset_str}"
        elif amt is not None:
            val = f"{amt}{reset_str}"
        else:
            continue
        g_order, g_label, w_order, lower = bucket_meta(bucket)
        grouped.setdefault((g_order, g_label), []).append((w_order, lower, val))

    for (_, g_label), entries in sorted(grouped.items()):
        entries.sort(key=lambda e: (e[0], e[1]))
        joined = "/".join(e[2] for e in entries)
        parts.append(f"{g_label} {joined}" if g_label else joined)

    print(" | ".join(parts) if parts else "N/A")


if __name__ == "__main__":
    main()
