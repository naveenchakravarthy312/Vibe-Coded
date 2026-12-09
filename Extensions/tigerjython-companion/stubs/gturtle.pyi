"""Type stubs for TigerJython's gturtle educational graphics library."""

from typing import Any, Callable, Optional, Tuple, Union, overload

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

# Direction & alignment constants
NORTH: float
EAST: float
SOUTH: float
WEST: float
NORD: float
OST: float
SUED: float
DEFAULT: int
STANDARD: int
ROUND: int
SQUARE: int


class TurtleFrame:
    """Container window for one or more Turtle instances."""

    def __init__(self, *args: Any, **kwargs: Any) -> None: ...
    def clear(self, color: Optional[ColorType] = None) -> None: ...
    def clean(self, color: Optional[ColorType] = None) -> None: ...
    def setTitle(self, title: str) -> None: ...
    def addStatusBar(self, height: int = 20) -> None: ...
    def setStatusText(self, text: str) -> None: ...
    def dispose(self) -> None: ...
    def repaint(self) -> None: ...
    def getPlayground(self) -> Any: ...


class Turtle:
    """Object-oriented TigerJython Turtle."""

    def __init__(
        self,
        frame: Optional[TurtleFrame] = None,
        color: Optional[ColorType] = None,
        *args: Any,
        **kwargs: Any,
    ) -> None: ...
    def forward(self, distance: float) -> "Turtle": ...
    def fd(self, distance: float) -> "Turtle": ...
    def back(self, distance: float) -> "Turtle": ...
    def bk(self, distance: float) -> "Turtle": ...
    def backward(self, distance: float) -> "Turtle": ...
    def right(self, angle: float) -> "Turtle": ...
    def rt(self, angle: float) -> "Turtle": ...
    def left(self, angle: float) -> "Turtle": ...
    def lt(self, angle: float) -> "Turtle": ...
    def rightArc(self, radius: float, angle: float) -> "Turtle": ...
    def leftArc(self, radius: float, angle: float) -> "Turtle": ...
    def penUp(self) -> "Turtle": ...
    def pu(self) -> "Turtle": ...
    def penDown(self) -> "Turtle": ...
    def pd(self) -> "Turtle": ...
    def isPenDown(self) -> bool: ...
    def setPenColor(self, color: ColorType) -> "Turtle": ...
    def setColor(self, color: ColorType) -> "Turtle": ...
    def getPenColor(self) -> Any: ...
    def setPenWidth(self, width: float) -> "Turtle": ...
    def penWidth(self, width: float) -> "Turtle": ...
    def getPenWidth(self) -> float: ...
    def setFillColor(self, color: ColorType) -> "Turtle": ...
    def getFillColor(self) -> Any: ...
    @overload
    def fill(self) -> "Turtle": ...
    @overload
    def fill(self, x: float, y: float) -> "Turtle": ...
    def startPath(self) -> "Turtle": ...
    def fillPath(self) -> "Turtle": ...
    @overload
    def setPos(self, x: float, y: float) -> "Turtle": ...
    @overload
    def setPos(self, pos: Tuple[float, float]) -> "Turtle": ...
    @overload
    def moveTo(self, x: float, y: float) -> "Turtle": ...
    @overload
    def moveTo(self, pos: Tuple[float, float]) -> "Turtle": ...
    def setX(self, x: float) -> "Turtle": ...
    def setY(self, y: float) -> "Turtle": ...
    def getX(self) -> float: ...
    def getY(self) -> float: ...
    def getPos(self) -> Tuple[float, float]: ...
    @overload
    def heading(self) -> float: ...
    @overload
    def heading(self, angle: float) -> "Turtle": ...
    def setHeading(self, angle: float) -> "Turtle": ...
    def getHeading(self) -> float: ...
    @overload
    def towards(self, x: float, y: float) -> float: ...
    @overload
    def towards(self, target: Any) -> float: ...
    @overload
    def distance(self, x: float, y: float) -> float: ...
    @overload
    def distance(self, target: Any) -> float: ...
    def dot(self, diameter: float = 5) -> "Turtle": ...
    def label(self, text: str, adjust: Optional[str] = None) -> "Turtle": ...
    def setFontSize(self, size: int) -> "Turtle": ...
    def setFont(self, font: Any) -> "Turtle": ...
    def hideTurtle(self) -> "Turtle": ...
    def ht(self) -> "Turtle": ...
    def showTurtle(self) -> "Turtle": ...
    def st(self) -> "Turtle": ...
    def isHidden(self) -> bool: ...
    def speed(self, speed: float) -> "Turtle": ...
    def clear(self, color: Optional[ColorType] = None) -> "Turtle": ...
    def clean(self, color: Optional[ColorType] = None) -> "Turtle": ...
    def home(self) -> "Turtle": ...
    def wrap(self) -> "Turtle": ...
    def clip(self) -> "Turtle": ...
    def setRandomPos(self) -> "Turtle": ...
    def setRandomHeading(self) -> "Turtle": ...
    def setCustomTurtle(self, imagePath: str) -> "Turtle": ...
    def getPixelColor(self) -> Any: ...
    def getPixelColorStr(self) -> str: ...
    def clone(self) -> "Turtle": ...


def makeTurtle(
    *args: Any,
    mouseHit: Optional[Callable[[float, float], Any]] = None,
    mouseDragged: Optional[Callable[[float, float], Any]] = None,
    mouseMoved: Optional[Callable[[float, float], Any]] = None,
    keyPressed: Optional[Callable[[Any], Any]] = None,
    keyReleased: Optional[Callable[[Any], Any]] = None,
    **kwargs: Any,
) -> Turtle:
    """Create a Turtle window and return the default Turtle instance."""
    ...


def forward(distance: float) -> None:
    """Move the turtle forward by the given distance in pixels."""
    ...


def fd(distance: float) -> None:
    """Alias for forward(distance)."""
    ...


def back(distance: float) -> None:
    """Move the turtle backward by the given distance in pixels."""
    ...


def bk(distance: float) -> None:
    """Alias for back(distance)."""
    ...


def backward(distance: float) -> None:
    """Alias for back(distance)."""
    ...


def right(angle: float) -> None:
    """Turn the turtle clockwise by angle degrees."""
    ...


def rt(angle: float) -> None:
    """Alias for right(angle)."""
    ...


def left(angle: float) -> None:
    """Turn the turtle counterclockwise by angle degrees."""
    ...


def lt(angle: float) -> None:
    """Alias for left(angle)."""
    ...


def rightArc(radius: float, angle: float) -> None:
    """Draw a clockwise circular arc with the given radius and central angle."""
    ...


def leftArc(radius: float, angle: float) -> None:
    """Draw a counterclockwise circular arc with the given radius and central angle."""
    ...


def penUp() -> None:
    """Lift the turtle pen so movement does not draw lines."""
    ...


def pu() -> None:
    """Alias for penUp()."""
    ...


def penDown() -> None:
    """Lower the turtle pen so movement draws lines."""
    ...


def pd() -> None:
    """Alias for penDown()."""
    ...


def isPenDown() -> bool:
    """Return True if the turtle pen is currently down."""
    ...


def setPenColor(color: ColorType) -> None:
    """Set the turtle's pen drawing color (e.g. 'red', RED, or RGB tuple)."""
    ...


def setColor(color: ColorType) -> None:
    """Set the turtle's body and pen color."""
    ...


def getPenColor() -> Any:
    """Return the current pen color."""
    ...


def setPenWidth(width: float) -> None:
    """Set the pen stroke width in pixels."""
    ...


def penWidth(width: float) -> None:
    """Alias for setPenWidth(width)."""
    ...


def getPenWidth() -> float:
    """Return the current pen width in pixels."""
    ...


def setFillColor(color: ColorType) -> None:
    """Set the fill color used by fill() and fillPath()."""
    ...


def getFillColor() -> Any:
    """Return the current fill color."""
    ...


@overload
def fill() -> None:
    """Flood-fill the enclosed region at the turtle's current position."""
    ...


@overload
def fill(x: float, y: float) -> None:
    """Flood-fill the enclosed region at coordinates (x, y)."""
    ...


def startPath() -> None:
    """Start recording a closed polygon path for fillPath()."""
    ...


def fillPath() -> None:
    """Fill the polygon path recorded since startPath()."""
    ...


@overload
def setPos(x: float, y: float) -> None:
    """Teleport the turtle to (x, y) without drawing a line."""
    ...


@overload
def setPos(pos: Tuple[float, float]) -> None:
    """Teleport the turtle to (x, y) tuple without drawing a line."""
    ...


@overload
def moveTo(x: float, y: float) -> None:
    """Move the turtle to (x, y), drawing a line if the pen is down."""
    ...


@overload
def moveTo(pos: Tuple[float, float]) -> None:
    """Move the turtle to (x, y) tuple, drawing a line if the pen is down."""
    ...


def setX(x: float) -> None:
    """Set the turtle's x-coordinate without drawing."""
    ...


def setY(y: float) -> None:
    """Set the turtle's y-coordinate without drawing."""
    ...


def getX() -> float:
    """Return the turtle's current x-coordinate."""
    ...


def getY() -> float:
    """Return the turtle's current y-coordinate."""
    ...


def getPos() -> Tuple[float, float]:
    """Return the turtle's current (x, y) coordinates."""
    ...


@overload
def heading() -> float:
    """Return the turtle's current heading in degrees (0 = North)."""
    ...


@overload
def heading(angle: float) -> None:
    """Set the turtle's heading in degrees (0 = North)."""
    ...


def setHeading(angle: float) -> None:
    """Set the turtle's heading in degrees (0 = North, 90 = East)."""
    ...


def getHeading() -> float:
    """Return the turtle's current heading in degrees."""
    ...


@overload
def towards(x: float, y: float) -> float:
    """Return the angle in degrees from the turtle towards (x, y)."""
    ...


@overload
def towards(target: Any) -> float:
    """Return the angle in degrees from the turtle towards another turtle or point."""
    ...


@overload
def distance(x: float, y: float) -> float:
    """Return the distance in pixels from the turtle to (x, y)."""
    ...


@overload
def distance(target: Any) -> float:
    """Return the distance in pixels from the turtle to another turtle or point."""
    ...


def dot(diameter: float = 5) -> None:
    """Draw a filled dot with the specified diameter at the turtle's position."""
    ...


def label(text: str, adjust: Optional[str] = None) -> None:
    """Draw a text label at the turtle's current position."""
    ...


def setFontSize(size: int) -> None:
    """Set the font size for label()."""
    ...


def setFont(font: Any) -> None:
    """Set the font object for label()."""
    ...


def hideTurtle() -> None:
    """Hide the turtle sprite for faster drawing."""
    ...


def ht() -> None:
    """Alias for hideTurtle()."""
    ...


def showTurtle() -> None:
    """Show the turtle sprite."""
    ...


def st() -> None:
    """Alias for showTurtle()."""
    ...


def isHidden() -> bool:
    """Return True if the turtle is currently hidden."""
    ...


def speed(speed: float) -> None:
    """Set the turtle movement speed (-1 for maximum speed)."""
    ...


def clear(color: Optional[ColorType] = None) -> None:
    """Clear the drawing area (optionally filling with color) and reset turtle."""
    ...


def clean(color: Optional[ColorType] = None) -> None:
    """Erase all drawings (optionally filling with color) without moving turtle."""
    ...


def home() -> None:
    """Move the turtle to (0, 0) facing North."""
    ...


def wrap() -> None:
    """Enable wrap-around mode at window borders."""
    ...


def clip() -> None:
    """Disable wrap-around mode at window borders."""
    ...


def setRandomPos() -> None:
    """Move the turtle to a random position in the playground."""
    ...


def setRandomHeading() -> None:
    """Set the turtle's heading to a random angle."""
    ...


def setCustomTurtle(imagePath: str) -> None:
    """Use a custom image file for the turtle sprite."""
    ...


def getPixelColor() -> Any:
    """Return the Color of the pixel under the turtle."""
    ...


def getPixelColorStr() -> str:
    """Return the color name/hex string of the pixel under the turtle."""
    ...


def makeColor(r: int, g: int, b: int, a: int = 255) -> Any:
    """Create an RGB/RGBA color from components in range 0..255."""
    ...


def delay(ms: int) -> None:
    """Pause execution for ms milliseconds."""
    ...


def sleep(ms: int) -> None:
    """Pause execution for ms milliseconds."""
    ...


def setTitle(title: str) -> None:
    """Set the title of the turtle window."""
    ...


def addStatusBar(height: int = 20) -> None:
    """Add a status bar at the bottom of the turtle window."""
    ...


def setStatusText(text: str) -> None:
    """Display text in the turtle window's status bar."""
    ...


def playTone(frequency: float, duration: int) -> None:
    """Play a sine tone at frequency (Hz) for duration (ms)."""
    ...


def dispose() -> None:
    """Close and dispose the turtle window."""
    ...


def repaint() -> None:
    """Trigger an immediate repaint of the turtle playground."""
    ...


def getKey() -> str:
    """Return the last key pressed as a single character, or ''."""
    ...


def getKeyCode() -> int:
    """Return the key code of the last pressed key."""
    ...


def getKeyWait() -> str:
    """Block until a key is pressed and return it as a character."""
    ...


def getKeyCodeWait() -> int:
    """Block until a key is pressed and return its key code."""
    ...


def kbhit() -> bool:
    """Return True if a key press is waiting in the keyboard buffer."""
    ...


def isLeftMouseButton() -> bool:
    """Return True if the left mouse button triggered the current event."""
    ...


def isRightMouseButton() -> bool:
    """Return True if the right mouse button triggered the current event."""
    ...
