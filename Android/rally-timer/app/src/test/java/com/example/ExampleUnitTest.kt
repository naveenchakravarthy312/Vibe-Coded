package com.example

import com.example.data.model.RallyPresets
import com.example.data.sync.StagePresetMatcher
import com.example.ui.viewmodel.WrcViewModel
import org.junit.Assert.*
import org.junit.Test

/**
 * Example local unit test, which will execute on the development machine (host).
 *
 * See [testing documentation](http://d.android.com/tools/testing).
 */
class ExampleUnitTest {
  @Test
  fun addition_isCorrect() {
    assertEquals(4, 2 + 2)
  }

  @Test
  fun carPresetsHaveAllTenCarsWithMatchingClasses() {
    val pairs = RallyPresets.CAR_CLASSES.flatMap { (carClass, cars) ->
      cars.map { car -> carClass to car }
    }
    assertEquals(10, pairs.size)
    assertTrue(pairs.any { (cls, car) -> cls == "WRC 2 (R5)" && car == "Peugeot 208 T16 R5" })
    assertTrue(pairs.any { (cls, car) -> cls == "Junior WRC" && car == "Ford Fiesta R2" })
  }

  @Test
  fun csvEscapeAndIsoTimestampFormatting() {
    assertEquals("\"Stage \"\"1\"\" North South\"", WrcViewModel.csvEscape("Stage \"1\"\nNorth\r\nSouth"))
    assertEquals("1970-01-01T00:00:00Z", WrcViewModel.formatIsoUtc(0L))
  }

  @Test
  fun stagePresetMatcherRejectsShortOcrNoiseAndMatchesValidStages() {
    // Short OCR fragments must not falsely match unrelated stages
    assertNull(StagePresetMatcher.matchStage(null, null, "de"))
    assertNull(StagePresetMatcher.matchStage(null, null, "en"))
    assertNull(StagePresetMatcher.matchStage(null, null, "st"))
    assertNull(StagePresetMatcher.matchStage(null, null, "a"))
    assertNull(StagePresetMatcher.matchStage(null, null, "robot"))

    // Exact short stage name and whole-word prefixed stage name still match
    val botExact = StagePresetMatcher.matchStage("spain", null, "Bot")
    assertNotNull(botExact)
    assertEquals("Bot", botExact!!.second.name)

    val botPrefixed = StagePresetMatcher.matchStage("spain", null, "SS1 Bot")
    assertNotNull(botPrefixed)
    assertEquals("Bot", botPrefixed!!.second.name)

    // Longer unique stage name matches cleanly
    val ouni = StagePresetMatcher.matchStage(null, null, "Ouninpohja")
    assertNotNull(ouni)
    assertEquals("finland", ouni!!.first.id)
    assertEquals("Ouninpohja", ouni.second.name)
  }
}
