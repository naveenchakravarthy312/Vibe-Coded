package com.example.ui.components

import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.core.RepeatMode
import androidx.compose.animation.core.animateFloat
import androidx.compose.animation.core.infiniteRepeatable
import androidx.compose.animation.core.rememberInfiniteTransition
import androidx.compose.animation.core.tween
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.foundation.background
import androidx.compose.foundation.gestures.awaitEachGesture
import androidx.compose.foundation.gestures.awaitFirstDown
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.text.selection.SelectionContainer
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.KeyboardArrowDown
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.draw.drawBehind
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.input.pointer.PointerEventPass
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.platform.LocalFocusManager
import androidx.compose.ui.platform.LocalViewConfiguration
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.text.AnnotatedString
import androidx.compose.ui.text.TextLayoutResult
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.rememberTextMeasurer
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.viewinterop.AndroidView
import com.example.terminal.AnsiTerminalParser
import com.example.terminal.TerminalCursor
import com.example.terminal.TerminalLine
import com.example.ui.theme.ScratchpadMonoFontFamily
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.launch

private class ParsedAnsiCache(private val maxEntries: Int = 2048) {
    private val map = object : LinkedHashMap<String, AnnotatedString>(256, 0.75f, true) {
        override fun removeEldestEntry(eldest: MutableMap.MutableEntry<String, AnnotatedString>?): Boolean {
            return size > maxEntries
        }
    }

    @Synchronized
    fun getOrParse(ansiText: String, isDark: Boolean): AnnotatedString {
        if (ansiText.isEmpty()) return AnnotatedString("")
        return map.getOrPut(ansiText) {
            AnsiTerminalParser.parse(ansiText, isDark)
        }
    }
}

@Composable
fun TerminalCanvas(
    linesFlow: StateFlow<List<TerminalLine>>,
    cursorFlow: StateFlow<TerminalCursor> = remember { MutableStateFlow(TerminalCursor(0L, 0)) },
    fontSizeSp: Int,
    autoScrollEnabled: Boolean,
    onSendText: (String) -> Unit = {},
    onSendBytes: (ByteArray) -> Unit = {},
    onTerminalSizeChanged: (cols: Int, rows: Int, widthPx: Int, heightPx: Int) -> Unit = { _, _, _, _ -> },
    onInputViewReady: (TerminalInputView) -> Unit = {},
    onTerminalFocusChanged: (Boolean) -> Unit = {},
    modifier: Modifier = Modifier
) {
    val lines by linesFlow.collectAsState()
    val cursor by cursorFlow.collectAsState()
    val listState = rememberLazyListState()
    val coroutineScope = rememberCoroutineScope()
    val textMeasurer = rememberTextMeasurer()
    val density = LocalDensity.current
    val focusManager = LocalFocusManager.current
    val viewConfiguration = LocalViewConfiguration.current

    val currentOnSendText by rememberUpdatedState(onSendText)
    val currentOnSendBytes by rememberUpdatedState(onSendBytes)
    val currentOnFocusChanged by rememberUpdatedState(onTerminalFocusChanged)

    var inputView by remember { mutableStateOf<TerminalInputView?>(null) }
    var isTerminalFocused by remember { mutableStateOf(false) }

    // Determine if terminal should treat as dark background
    val isDark = MaterialTheme.colorScheme.background.red < 0.5f
    val cursorColor = MaterialTheme.colorScheme.primary

    val infiniteTransition = rememberInfiniteTransition(label = "terminalCursorBlink")
    val blinkAlpha by infiniteTransition.animateFloat(
        initialValue = 0.75f,
        targetValue = 0.20f,
        animationSpec = infiniteRepeatable(
            animation = tween(550),
            repeatMode = RepeatMode.Reverse
        ),
        label = "cursorAlpha"
    )
    val cursorAlpha = if (isTerminalFocused) blinkAlpha else 0.35f

    // Per-theme LRU cache so unchanged scrollback lines are never re-parsed on network bursts
    val parsedCache = remember(isDark) { ParsedAnsiCache(maxEntries = 2048) }

    val isAtBottom by remember {
        derivedStateOf {
            val layoutInfo = listState.layoutInfo
            val total = layoutInfo.totalItemsCount
            if (total == 0) {
                true
            } else {
                val lastVisible = layoutInfo.visibleItemsInfo.lastOrNull()
                lastVisible != null && lastVisible.index >= total - 2
            }
        }
    }

    // Track whether the user is actively following the bottom of the terminal
    var stickToBottom by remember { mutableStateOf(true) }

    LaunchedEffect(listState) {
        snapshotFlow { listState.isScrollInProgress to isAtBottom }
            .collect { (inProgress, atBottom) ->
                if (inProgress) {
                    stickToBottom = atBottom
                }
            }
    }

    val lastLineText = lines.lastOrNull()?.ansiText
    // Auto-scroll when new output arrives or cursor updates
    LaunchedEffect(lines.size, lastLineText, cursor, autoScrollEnabled) {
        if (autoScrollEnabled && stickToBottom && lines.isNotEmpty()) {
            listState.scrollToItem(lines.lastIndex)
        }
    }

    val showScrollToBottom by remember {
        derivedStateOf {
            listState.layoutInfo.totalItemsCount > 5 && !isAtBottom
        }
    }

    val terminalTextStyle = remember(fontSizeSp) {
        TextStyle(
            fontFamily = ScratchpadMonoFontFamily,
            fontSize = fontSizeSp.sp,
            lineHeight = (fontSizeSp + 6).sp,
            fontWeight = FontWeight.Normal
        )
    }

    BoxWithConstraints(
        modifier = modifier
            .fillMaxSize()
            .background(MaterialTheme.colorScheme.background)
            .pointerInput(Unit) {
                awaitEachGesture {
                    val down = awaitFirstDown(requireUnconsumed = false)
                    val downTime = System.currentTimeMillis()
                    val downPos = down.position
                    var moved = false
                    while (true) {
                        val event = awaitPointerEvent(PointerEventPass.Final)
                        val change = event.changes.firstOrNull { it.id == down.id } ?: break
                        if (!change.pressed) {
                            val elapsed = System.currentTimeMillis() - downTime
                            if (!moved && !change.isConsumed && elapsed < viewConfiguration.longPressTimeoutMillis) {
                                focusManager.clearFocus(force = true)
                                inputView?.focusAndShowKeyboard()
                            }
                            break
                        }
                        if ((change.position - downPos).getDistance() > viewConfiguration.touchSlop) {
                            moved = true
                        }
                    }
                }
            }
    ) {
        val horizontalPaddingPx = with(density) { 24.dp.roundToPx() }
        val verticalPaddingPx = with(density) { 16.dp.roundToPx() }
        val contentWidthPx = (constraints.maxWidth - horizontalPaddingPx).coerceAtLeast(1)
        val contentHeightPx = (constraints.maxHeight - verticalPaddingPx).coerceAtLeast(1)

        val charMetrics = remember(terminalTextStyle, density) {
            textMeasurer.measure("M", style = terminalTextStyle).size
        }

        val cols = if (charMetrics.width > 0) (contentWidthPx / charMetrics.width).coerceIn(20, 300) else 80
        val rows = if (charMetrics.height > 0) (contentHeightPx / charMetrics.height).coerceIn(8, 200) else 24

        LaunchedEffect(cols, rows, contentWidthPx, contentHeightPx) {
            onTerminalSizeChanged(cols, rows, contentWidthPx, contentHeightPx)
            if (autoScrollEnabled && stickToBottom && lines.isNotEmpty()) {
                listState.scrollToItem(lines.lastIndex)
            }
        }

        // Hidden 1dp focusable input bridge keeping View.VISIBLE for Android IME InputConnection
        AndroidView(
            factory = { ctx ->
                TerminalInputView(ctx).apply {
                    this.onSendText = { text -> currentOnSendText(text) }
                    this.onSendBytes = { bytes -> currentOnSendBytes(bytes) }
                    this.onTerminalFocusChanged = { focused ->
                        isTerminalFocused = focused
                        currentOnFocusChanged(focused)
                    }
                    inputView = this
                    onInputViewReady(this)
                }
            },
            update = { view ->
                view.onSendText = { text -> currentOnSendText(text) }
                view.onSendBytes = { bytes -> currentOnSendBytes(bytes) }
                view.onTerminalFocusChanged = { focused ->
                    isTerminalFocused = focused
                    currentOnFocusChanged(focused)
                }
            },
            modifier = Modifier
                .size(1.dp)
                .alpha(0f)
                .testTag("terminal_direct_input")
        )

        SelectionContainer {
            LazyColumn(
                state = listState,
                contentPadding = PaddingValues(start = 12.dp, end = 12.dp, top = 8.dp, bottom = 24.dp),
                modifier = Modifier
                    .fillMaxSize()
                    .testTag("terminal_text_canvas")
            ) {
                items(
                    items = lines,
                    key = { it.id }
                ) { line ->
                    val annotatedLine = remember(line.ansiText, isDark) {
                        parsedCache.getOrParse(line.ansiText, isDark)
                    }
                    val isCursorLine = cursor.lineId == line.id
                    var textLayout by remember(line.id) { mutableStateOf<TextLayoutResult?>(null) }

                    Text(
                        text = annotatedLine,
                        style = terminalTextStyle,
                        onTextLayout = { textLayout = it },
                        modifier = Modifier
                            .fillMaxWidth()
                            .drawBehind {
                                if (isCursorLine) {
                                    val layout = textLayout ?: return@drawBehind
                                    val safeOffset = cursor.col.coerceIn(0, annotatedLine.length)
                                    val cursorRect = layout.getCursorRect(safeOffset)
                                    val blockWidth = charMetrics.width.toFloat().coerceAtLeast(2.dp.toPx())
                                    drawRect(
                                        color = cursorColor.copy(alpha = cursorAlpha),
                                        topLeft = Offset(cursorRect.left, cursorRect.top),
                                        size = Size(blockWidth, cursorRect.height)
                                    )
                                }
                            }
                    )
                }
            }
        }

        // Floating Scroll-to-Bottom Button
        AnimatedVisibility(
            visible = showScrollToBottom,
            enter = fadeIn(),
            exit = fadeOut(),
            modifier = Modifier
                .align(Alignment.BottomEnd)
                .padding(16.dp)
        ) {
            FloatingActionButton(
                onClick = {
                    stickToBottom = true
                    if (lines.isNotEmpty()) {
                        coroutineScope.launch {
                            listState.animateScrollToItem(lines.lastIndex)
                        }
                    }
                },
                shape = CircleShape,
                containerColor = MaterialTheme.colorScheme.surfaceVariant,
                contentColor = MaterialTheme.colorScheme.primary,
                modifier = Modifier.size(40.dp).testTag("scroll_to_bottom_fab")
            ) {
                Icon(
                    imageVector = Icons.Default.KeyboardArrowDown,
                    contentDescription = "Scroll to bottom",
                    modifier = Modifier.size(20.dp)
                )
            }
        }
    }
}
