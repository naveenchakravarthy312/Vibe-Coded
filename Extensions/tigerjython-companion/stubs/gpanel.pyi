"""Type stubs for TigerJython's gpanel 2D graphics library."""

from typing import Any, Callable, Optional, Sequence, Tuple, Union, overload

ColorType = Union[str, Tuple[int, int, int], Tuple[int, int, int, int], Any]

# English color constants
RED: ColorType
BLUE: ColorType
GREEN: ColorType
YELLOW: ColorType
BLACK: ColorType
WHITE: ColorType
GRAY: ColorType
DARKGRAY: ColorType
LIGHTGRAY: ColorType
CYAN: ColorType
MAGENTA: ColorType
ORANGE: ColorType
PINK: ColorType
BROWN: ColorType
PURPLE: ColorType
VIOLET: ColorType
GOLD: ColorType
SILVER: ColorType

# German color constants
ROT: ColorType
BLAU: ColorType
GRUEN: ColorType
GELB: ColorType
SCHWARZ: ColorType
WEISS: ColorType
GRAU: ColorType
DUNKELGRAU: ColorType
HELLGRAU: ColorType
ROSA: ColorType
BRAUN: ColorType
VIOLETT: ColorType
TUERKIS: ColorType


class Size:
    """Pixel dimensions helper for GPanel initialization."""

    width: int
    height: int

    def __init__(self, width: int, height: int) -> None: ...


class GPanel:
    """Object-oriented TigerJython GPanel graphics window."""

    @overload
    def __init__(self) -> None: ...
    @overload
    def __init__(self, xmin: float, xmax: float, ymin: float, ymax: float) -> None: ...
    @overload
    def __init__(self, size: Size, *args: Any, **kwargs: Any) -> None: ...
    @overload
    def __init__(self, *args: Any, **kwargs: Any) -> None: ...

    def window(self, xmin: float, xmax: float, ymin: float, ymax: float) -> None: ...
    def size(self, width: int, height: int) -> None: ...
    def title(self, text: str) -> None: ...
    def setTitle(self, text: str) -> None: ...
    @overload
    def move(self, x: float, y: float) -> None: ...
    @overload
    def move(self, pos: Tuple[float, float]) -> None: ...
    @overload
    def draw(self, x: float, y: float) -> None: ...
    @overload
    def draw(self, pos: Tuple[float, float]) -> None: ...
    @overload
    def pos(self, x: float, y: float) -> None: ...
    @overload
    def pos(self, pos: Tuple[float, float]) -> None: ...
    def getPosX(self) -> float: ...
    def getPosY(self) -> float: ...
    def getPos(self) -> Tuple[float, float]: ...
    def line(self, x1: float, y1: float, x2: float, y2: float) -> None: ...
    def circle(self, radius: float) -> None: ...
    def fillCircle(self, radius: float) -> None: ...
    def ellipse(self, a: float, b: float) -> None: ...
    def fillEllipse(self, a: float, b: float) -> None: ...
    def arc(self, radius: float, startAngle: float, extendAngle: float) -> None: ...
    def fillArc(self, radius: float, startAngle: float, extendAngle: float) -> None: ...
    @overload
    def rectangle(self, width: float, height: float) -> None: ...
    @overload
    def rectangle(self, x1: float, y1: float, x2: float, y2: float) -> None: ...
    @overload
    def fillRectangle(self, width: float, height: float) -> None: ...
    @overload
    def fillRectangle(self, x1: float, y1: float, x2: float, y2: float) -> None: ...
    @overload
    def triangle(
        self, x1: float, y1: float, x2: float, y2: float, x3: float, y3: float
    ) -> None: ...
    @overload
    def triangle(
        self,
        p1: Tuple[float, float],
        p2: Tuple[float, float],
        p3: Tuple[float, float],
    ) -> None: ...
    @overload
    def fillTriangle(
        self, x1: float, y1: float, x2: float, y2: float, x3: float, y3: float
    ) -> None: ...
    @overload
    def fillTriangle(
        self,
        p1: Tuple[float, float],
        p2: Tuple[float, float],
        p3: Tuple[float, float],
    ) -> None: ...
    def polygon(self, corners: Sequence[Tuple[float, float]]) -> None: ...
    def fillPolygon(self, corners: Sequence[Tuple[float, float]]) -> None: ...
    @overload
    def text(self, text: str) -> None: ...
    @overload
    def text(self, x: float, y: float, text: str) -> None: ...
    @overload
    def text(
        self,
        x: float,
        y: float,
        text: str,
        font: Any,
        textColor: ColorType,
        bgColor: ColorType,
    ) -> None: ...
    def clear(self) -> None: ...
    def erase(self) -> None: ...
    def setColor(self, color: ColorType) -> Any: ...
    def bgColor(self, color: ColorType) -> Any: ...
    def lineWidth(self, width: int) -> int: ...
    def setLineWidth(self, width: int) -> None: ...
    def font(self, font: Any) -> None: ...
    @overload
    def point(self) -> None: ...
    @overload
    def point(self, x: float, y: float) -> None: ...
    def image(self, imagePath: str, x: float = 0, y: float = 0) -> None: ...
    def repaint(self) -> None: ...
    def enableRepaint(self, enable: bool) -> None: ...
    def delay(self, ms: int) -> None: ...
    def getKey(self) -> str: ...
    def getKeyWait(self) -> str: ...
    def getKeyCode(self) -> int: ...
    def getKeyCodeWait(self) -> int: ...
    def kbhit(self) -> bool: ...
    def mousePressed(self) -> bool: ...
    def isLeftMouseButton(self) -> bool: ...
    def isRightMouseButton(self) -> bool: ...
    def getMouseX(self) -> float: ...
    def getMouseY(self) -> float: ...
    def toUserX(self, windowX: int) -> float: ...
    def toUserY(self, windowY: int) -> float: ...
    def toWindowX(self, userX: float) -> int: ...
    def toWindowY(self, userY: float) -> int: ...
    def getPixelColor(self, x: float, y: float) -> Any: ...
    def getPixelColorStr(self, x: float, y: float) -> str: ...
    def addStatusBar(self, height: int = 20) -> None: ...
    def setStatusText(self, text: str) -> None: ...
    def dispose(self) -> None: ...
    def keep(self) -> None: ...


@overload
def makeGPanel(
    *,
    mousePressed: Optional[Callable[[float, float], Any]] = None,
    mouseReleased: Optional[Callable[[float, float], Any]] = None,
    mouseDragged: Optional[Callable[[float, float], Any]] = None,
    mouseMoved: Optional[Callable[[float, float], Any]] = None,
    mouseClicked: Optional[Callable[[float, float], Any]] = None,
    keyPressed: Optional[Callable[[Any], Any]] = None,
    keyReleased: Optional[Callable[[Any], Any]] = None,
) -> GPanel:
    """Create a default GPanel window with user coordinates [0..1, 0..1]."""
    ...


@overload
def makeGPanel(
    xmin: float,
    xmax: float,
    ymin: float,
    ymax: float,
    *,
    mousePressed: Optional[Callable[[float, float], Any]] = None,
    mouseReleased: Optional[Callable[[float, float], Any]] = None,
    mouseDragged: Optional[Callable[[float, float], Any]] = None,
    mouseMoved: Optional[Callable[[float, float], Any]] = None,
    mouseClicked: Optional[Callable[[float, float], Any]] = None,
    keyPressed: Optional[Callable[[Any], Any]] = None,
    keyReleased: Optional[Callable[[Any], Any]] = None,
) -> GPanel:
    """Create a GPanel window with custom world coordinate bounds."""
    ...


@overload
def makeGPanel(size: Size, *args: Any, **kwargs: Any) -> GPanel:
    """Create a GPanel window with an explicit pixel Size."""
    ...


@overload
def makeGPanel(*args: Any, **kwargs: Any) -> GPanel:
    """Create a GPanel window."""
    ...


def window(xmin: float, xmax: float, ymin: float, ymax: float) -> None:
    """Set the user coordinate system bounds [xmin, xmax] x [ymin, ymax]."""
    ...


def size(width: int, height: int) -> None:
    """Resize the GPanel canvas in pixels."""
    ...


def title(text: str) -> None:
    """Set the title of the GPanel window."""
    ...


def setTitle(text: str) -> None:
    """Set the title of the GPanel window."""
    ...


@overload
def move(x: float, y: float) -> None:
    """Move the graphics cursor to (x, y) without drawing."""
    ...


@overload
def move(pos: Tuple[float, float]) -> None:
    """Move the graphics cursor to (x, y) tuple without drawing."""
    ...


@overload
def draw(x: float, y: float) -> None:
    """Draw a line from the current cursor position to (x, y)."""
    ...


@overload
def draw(pos: Tuple[float, float]) -> None:
    """Draw a line from the current cursor position to (x, y) tuple."""
    ...


@overload
def pos(x: float, y: float) -> None:
    """Alias for move(x, y): position the cursor without drawing."""
    ...


@overload
def pos(pos: Tuple[float, float]) -> None:
    """Alias for move(pos): position the cursor without drawing."""
    ...


def getPosX() -> float:
    """Return the current cursor x-coordinate."""
    ...


def getPosY() -> float:
    """Return the current cursor y-coordinate."""
    ...


def getPos() -> Tuple[float, float]:
    """Return the current cursor (x, y) coordinates."""
    ...


def line(x1: float, y1: float, x2: float, y2: float) -> None:
    """Draw a line segment from (x1, y1) to (x2, y2)."""
    ...


def circle(radius: float) -> None:
    """Draw a circle centered at the current cursor position."""
    ...


def fillCircle(radius: float) -> None:
    """Draw a filled circle centered at the current cursor position."""
    ...


def ellipse(a: float, b: float) -> None:
    """Draw an ellipse centered at the cursor with semi-axes a and b."""
    ...


def fillEllipse(a: float, b: float) -> None:
    """Draw a filled ellipse centered at the cursor with semi-axes a and b."""
    ...


def arc(radius: float, startAngle: float, extendAngle: float) -> None:
    """Draw a circular arc centered at the cursor."""
    ...


def fillArc(radius: float, startAngle: float, extendAngle: float) -> None:
    """Draw a filled circular sector centered at the cursor."""
    ...


@overload
def rectangle(width: float, height: float) -> None:
    """Draw a rectangle centered at the cursor with given width and height."""
    ...


@overload
def rectangle(x1: float, y1: float, x2: float, y2: float) -> None:
    """Draw a rectangle with opposite corners (x1, y1) and (x2, y2)."""
    ...


@overload
def fillRectangle(width: float, height: float) -> None:
    """Draw a filled rectangle centered at the cursor with given width and height."""
    ...


@overload
def fillRectangle(x1: float, y1: float, x2: float, y2: float) -> None:
    """Draw a filled rectangle with opposite corners (x1, y1) and (x2, y2)."""
    ...


@overload
def triangle(
    x1: float, y1: float, x2: float, y2: float, x3: float, y3: float
) -> None:
    """Draw a triangle defined by vertices (x1, y1), (x2, y2), (x3, y3)."""
    ...


@overload
def triangle(
    p1: Tuple[float, float],
    p2: Tuple[float, float],
    p3: Tuple[float, float],
) -> None:
    """Draw a triangle defined by three (x, y) vertex tuples."""
    ...


@overload
def fillTriangle(
    x1: float, y1: float, x2: float, y2: float, x3: float, y3: float
) -> None:
    """Draw a filled triangle defined by vertices (x1, y1), (x2, y2), (x3, y3)."""
    ...


@overload
def fillTriangle(
    p1: Tuple[float, float],
    p2: Tuple[float, float],
    p3: Tuple[float, float],
) -> None:
    """Draw a filled triangle defined by three (x, y) vertex tuples."""
    ...


def polygon(corners: Sequence[Tuple[float, float]]) -> None:
    """Draw a closed polygon through the given sequence of (x, y) corners."""
    ...


def fillPolygon(corners: Sequence[Tuple[float, float]]) -> None:
    """Draw a filled polygon through the given sequence of (x, y) corners."""
    ...


@overload
def text(text: str) -> None:
    """Draw text at the current cursor position."""
    ...


@overload
def text(x: float, y: float, text: str) -> None:
    """Draw text at coordinates (x, y)."""
    ...


@overload
def text(
    x: float,
    y: float,
    text: str,
    font: Any,
    textColor: ColorType,
    bgColor: ColorType,
) -> None:
    """Draw styled text at (x, y) with explicit font and colors."""
    ...


def clear() -> None:
    """Clear the panel using the current background color."""
    ...


def erase() -> None:
    """Erase the panel drawings without resetting coordinates."""
    ...


def setColor(color: ColorType) -> Any:
    """Set the current drawing color and return the previous color."""
    ...


def bgColor(color: ColorType) -> Any:
    """Set and apply the background color, returning the previous background color."""
    ...


def lineWidth(width: int) -> int:
    """Set the line width in pixels and return the previous width."""
    ...


def setLineWidth(width: int) -> None:
    """Set the line width in pixels."""
    ...


def font(font: Any) -> None:
    """Set the font used by text()."""
    ...


@overload
def point() -> None:
    """Draw a single pixel point at the current cursor position."""
    ...


@overload
def point(x: float, y: float) -> None:
    """Draw a single pixel point at (x, y)."""
    ...


def image(imagePath: str, x: float = 0, y: float = 0) -> None:
    """Draw an image from imagePath with lower-left corner at (x, y)."""
    ...


def repaint() -> None:
    """Refresh the GPanel display immediately."""
    ...


def enableRepaint(enable: bool) -> None:
    """Enable or disable automatic repainting after each draw call."""
    ...


def delay(ms: int) -> None:
    """Pause execution for ms milliseconds."""
    ...


def getKey() -> str:
    """Return the last key pressed as a character, or ''."""
    ...


def getKeyWait() -> str:
    """Block until a key is pressed and return it as a character."""
    ...


def getKeyCode() -> int:
    """Return the virtual key code of the last key pressed."""
    ...


def getKeyCodeWait() -> int:
    """Block until a key is pressed and return its virtual key code."""
    ...


def kbhit() -> bool:
    """Return True if a key press is available in the keyboard buffer."""
    ...


def mousePressed() -> bool:
    """Return True if a mouse button is currently pressed."""
    ...


def isLeftMouseButton() -> bool:
    """Return True if the left mouse button is active."""
    ...


def isRightMouseButton() -> bool:
    """Return True if the right mouse button is active."""
    ...


def getMouseX() -> float:
    """Return the current mouse x-coordinate in user space."""
    ...


def getMouseY() -> float:
    """Return the current mouse y-coordinate in user space."""
    ...


def toUserX(windowX: int) -> float:
    """Convert pixel x-coordinate to user coordinate."""
    ...


def toUserY(windowY: int) -> float:
    """Convert pixel y-coordinate to user coordinate."""
    ...


def toWindowX(userX: float) -> int:
    """Convert user x-coordinate to pixel coordinate."""
    ...


def toWindowY(userY: float) -> int:
    """Convert user y-coordinate to pixel coordinate."""
    ...


def getPixelColor(x: float, y: float) -> Any:
    """Return the Color of the pixel at user coordinates (x, y)."""
    ...


def getPixelColorStr(x: float, y: float) -> str:
    """Return the color name/hex string at user coordinates (x, y)."""
    ...


def makeColor(r: int, g: int, b: int, a: int = 255) -> Any:
    """Create an RGB/RGBA color from components in range 0..255."""
    ...


def getRandomX11Color() -> str:
    """Return a random X11 color name string."""
    ...


def addStatusBar(height: int = 20) -> None:
    """Add a status bar at the bottom of the GPanel window."""
    ...


def setStatusText(text: str) -> None:
    """Set the text displayed in the status bar."""
    ...


def dispose() -> None:
    """Close and dispose the GPanel window."""
    ...


def keep() -> None:
    """Keep the GPanel window open after script completion."""
    ...
