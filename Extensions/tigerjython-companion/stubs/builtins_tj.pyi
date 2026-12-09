"""Type stubs for TigerJython's built-in dialog and console helper functions."""

from typing import Any, Optional


def inputInt(prompt: str = "", default: Optional[int] = None) -> int:
    """Display a TigerJython modal input dialog and return an integer value."""
    ...


def inputFloat(prompt: str = "", default: Optional[float] = None) -> float:
    """Display a TigerJython modal input dialog and return a floating-point value."""
    ...


def inputString(prompt: str = "", default: Optional[str] = None) -> str:
    """Display a TigerJython modal input dialog and return a string value."""
    ...


def msgDlg(*args: Any, title: str = "TigerJython") -> None:
    """Display a modal message dialog containing the given text or values."""
    ...


def askYesNo(prompt: str, title: str = "TigerJython") -> bool:
    """Display a Yes/No confirmation dialog and return True for Yes, False for No."""
    ...


def clrscr() -> None:
    """Clear the TigerJython output console."""
    ...
