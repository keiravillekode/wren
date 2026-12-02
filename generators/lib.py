"""Helpers for rendering canonical data values as Wren source code."""

import textwrap
from collections.abc import Callable, Iterable
from typing import Any

INDENT = "  "

_ESCAPES = {
    "\\": "\\\\",
    '"': '\\"',
    "%": "\\%",
    "\n": "\\n",
    "\r": "\\r",
    "\t": "\\t",
    "\0": "\\0",
}


def wren_string(value: str) -> str:
    """Render a string as a Wren string literal."""
    return '"' + "".join(_ESCAPES.get(char, char) for char in value) + '"'


def wren_value(value: Any) -> str:
    """Render null, a boolean, number, string, list or map on a single line."""
    if value is None:
        return "null"
    if isinstance(value, bool):
        return "true" if value else "false"
    if isinstance(value, (int, float)):
        return str(value)
    if isinstance(value, str):
        return wren_string(value)
    if isinstance(value, dict):
        return wren_inline_map(value)
    return wren_inline_list(value)


def wren_inline_list(values: Iterable[Any]) -> str:
    """Render a list literal on a single line."""
    return "[" + ", ".join(wren_value(value) for value in values) + "]"


def wren_list(values: Iterable[Any], render: Callable[[Any], str] = wren_value) -> str:
    """Render a list literal with one element per line."""
    items = [render(value) for value in values]
    if not items:
        return "[]"
    return "[\n" + "".join(f"{INDENT}{item},\n" for item in items) + "]"


def wren_inline_map(values: dict[str, Any]) -> str:
    """Render a map literal with string keys on a single line."""
    entries = (f"{wren_string(k)}: {wren_value(v)}" for k, v in values.items())
    return "{" + ", ".join(entries) + "}"


def is_error(expected: Any) -> bool:
    """Report whether a canonical expected value describes an error."""
    return isinstance(expected, dict) and "error" in expected


def indent(text: str, levels: int = 1) -> str:
    """Indent every non-empty line of text."""
    return textwrap.indent(text, INDENT * levels)


def expect_equal(actual: str, expected: str) -> str:
    """Expect that two expressions are equal."""
    return f"Expect.value({actual}).toEqual({expected})"


def expect_aborts(statement: str, message: str) -> str:
    """Expect that a statement aborts the fiber with the given message."""
    return "\n".join(
        [
            "Expect.that {",
            indent(statement),
            f"}}.abortsWith({wren_string(message)})",
        ]
    )


def expect_result(call: str, expected: Any) -> str:
    """Expect that a call aborts if an error is expected, else that it is equal."""
    if is_error(expected):
        return expect_aborts(call, expected["error"])
    return expect_equal(call, wren_value(expected))
