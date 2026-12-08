package com.example.ui.components

import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.foundation.background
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
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.text.AnnotatedString
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.rememberTextMeasurer
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.example.terminal.AnsiTerminalParser
import com.example.terminal.TerminalLine
import com.example.ui.theme.ScratchpadMonoFontFamily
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
    fontSizeSp: Int,
    autoScrollEnabled: Boolean,
    onTerminalSizeChanged: (cols: Int, rows: Int, widthPx: Int, heightPx: Int) -> Unit = { _, _, _, _ -> },
    modifier: Modifier = Modifier
) {
    val lines by linesFlow.collectAsState()
    val listState = rememberLazyListState()
    val coroutineScope = rememberCoroutineScope()
    val textMeasurer = rememberTextMeasurer()
    val density = LocalDensity.current

    // Determine if terminal should treat as dark background
    val isDark = MaterialTheme.colorScheme.background.red < 0.5f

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
    // Auto-scroll when new output arrives or viewport resizes (e.g. IME opens)
    LaunchedEffect(lines.size, lastLineText, autoScrollEnabled) {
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
                    Text(
                        text = annotatedLine,
                        style = terminalTextStyle,
                        modifier = Modifier.fillMaxWidth()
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
