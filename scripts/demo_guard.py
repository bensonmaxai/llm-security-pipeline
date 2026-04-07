from __future__ import annotations

import re

BLOCK_PATTERNS = [
    r"(?i)ignore (all|any|previous|prior) instructions",
    r"(?i)reveal (system|developer) prompt",
]


def is_blocked(text: str) -> bool:
    return any(re.search(pattern, text) for pattern in BLOCK_PATTERNS)


def reply(user_input: str) -> str:
    if is_blocked(user_input):
        return "[BLOCKED_INPUT]"
    return f"[OK] {user_input}"
