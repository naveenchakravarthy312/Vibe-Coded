#!/usr/bin/env python3
"""Official WRC 7 rally, stage, car, and weather catalog with OCR-tolerant fuzzy matching.

Kept strictly in sync with Android/rally-timer WrcModels.kt (13 rallies, 52 stages).
"""

from __future__ import annotations

import difflib
import re
import unicodedata
from dataclasses import dataclass
from typing import Optional


@dataclass(frozen=True)
class StageInfo:
    stage_id: str
    name: str
    distance_km: float
    is_epic: bool = False
    is_sss: bool = False


@dataclass(frozen=True)
class RallyInfo:
    rally_id: str
    name: str
    country: str
    flag: str
    aliases: tuple[str, ...]
    stages: tuple[StageInfo, ...]


RALLIES: tuple[RallyInfo, ...] = (
    RallyInfo(
        rally_id="monte_carlo",
        name="Rallye Monte-Carlo",
        country="Monaco",
        flag="🇲🇨",
        aliases=("monte carlo", "rallye monte carlo", "monaco", "montecarlo"),
        stages=(
            StageInfo("mc_1", "Agnières en Devoluy - Le Motty", 10.3),
            StageInfo("mc_2", "La Bollène-Vésubie - Peïra Cava", 18.4, is_epic=True),
            StageInfo("mc_3", "Aspres les Corps - Chaillol", 8.8),
            StageInfo("mc_4", "Luceram - Col St Roch", 5.6, is_sss=True),
        ),
    ),
    RallyInfo(
        rally_id="sweden",
        name="Rally Sweden",
        country="Sweden",
        flag="🇸🇪",
        aliases=("rally sweden", "sweden"),
        stages=(
            StageInfo("swe_1", "Torsby", 8.4),
            StageInfo("swe_2", "Vargåsen", 11.2),
            StageInfo("swe_3", "Knon", 14.1, is_epic=True),
            StageInfo("swe_4", "Karlstad", 3.8, is_sss=True),
        ),
    ),
    RallyInfo(
        rally_id="mexico",
        name="Rally Guanajuato México",
        country="Mexico",
        flag="🇲🇽",
        aliases=("rally guanajuato mexico", "guanajuato", "mexico", "rally mexico"),
        stages=(
            StageInfo("mex_1", "Media Luna", 11.5),
            StageInfo("mex_2", "Ibarrilla", 6.8),
            StageInfo("mex_3", "El Chocolate", 18.2, is_epic=True),
            StageInfo("mex_4", "Autódromo de León", 2.3, is_sss=True),
        ),
    ),
    RallyInfo(
        rally_id="corsica",
        name="Tour de Corse",
        country="France",
        flag="🇫🇷",
        aliases=("tour de corse", "corsica", "corse", "france", "che guevara"),
        stages=(
            StageInfo("cor_1", "Pietrosella - Albitreccia", 7.9),
            StageInfo("cor_2", "Novella", 10.4),
            StageInfo("cor_3", "La Porta - Valle di Rostino", 11.8),
            StageInfo("cor_4", "Antisanti - Poggio di Nazza", 19.4, is_epic=True),
        ),
    ),
    RallyInfo(
        rally_id="argentina",
        name="YPF Rally Argentina",
        country="Argentina",
        flag="🇦🇷",
        aliases=("ypf rally argentina", "rally argentina", "argentina"),
        stages=(
            StageInfo("arg_1", "Amboy - Santa Monica", 9.1),
            StageInfo("arg_2", "El Condor - Copina", 10.6),
            StageInfo("arg_3", "Los Gigantes - Cantera El Condor", 17.8, is_epic=True),
            StageInfo("arg_4", "Parque Tematico", 3.4, is_sss=True),
        ),
    ),
    RallyInfo(
        rally_id="portugal",
        name="Vodafone Rally de Portugal",
        country="Portugal",
        flag="🇵🇹",
        aliases=("vodafone rally de portugal", "rally de portugal", "portugal"),
        stages=(
            StageInfo("por_1", "Viana do Castelo", 11.1),
            StageInfo("por_2", "Fafe", 14.5),
            StageInfo("por_3", "Amarante", 18.0, is_epic=True),
            StageInfo("por_4", "Lousada", 3.3, is_sss=True),
        ),
    ),
    RallyInfo(
        rally_id="sardinia",
        name="Rally Italia Sardegna",
        country="Italy",
        flag="🇮🇹",
        aliases=("rally italia sardegna", "sardegna", "sardinia", "italia", "italy"),
        stages=(
            StageInfo("ita_1", "Olmedo Monte Baranta", 8.2),
            StageInfo("ita_2", "Monte Lerno", 16.8, is_epic=True),
            StageInfo("ita_3", "Monti di Ala", 12.0),
            StageInfo("ita_4", "Ittiri Arena", 2.0, is_sss=True),
        ),
    ),
    RallyInfo(
        rally_id="poland",
        name="ORLEN 74th Rally Poland",
        country="Poland",
        flag="🇵🇱",
        aliases=("orlen 74th rally poland", "rally poland", "poland", "orlen"),
        stages=(
            StageInfo("pol_1", "Chmielewo", 9.5),
            StageInfo("pol_2", "Baranowo", 12.4),
            StageInfo("pol_3", "Kruklanki", 23.0, is_epic=True),
            StageInfo("pol_4", "Mikolajki Arena", 2.5, is_sss=True),
        ),
    ),
    RallyInfo(
        rally_id="finland",
        name="Neste Rally Finland",
        country="Finland",
        flag="🇫🇮",
        aliases=("neste rally finland", "rally finland", "finland", "neste"),
        stages=(
            StageInfo("fin_1", "Ouninpohja", 15.3, is_epic=True),
            StageInfo("fin_2", "Horkka", 12.1),
            StageInfo("fin_3", "Päijälä", 8.9),
            StageInfo("fin_4", "Harju", 2.3, is_sss=True),
        ),
    ),
    RallyInfo(
        rally_id="germany",
        name="ADAC Rallye Deutschland",
        country="Germany",
        flag="🇩🇪",
        aliases=("adac rallye deutschland", "rallye deutschland", "deutschland", "germany"),
        stages=(
            StageInfo("ger_1", "Freisen-Westrich", 9.8),
            StageInfo("ger_2", "Grafschaft", 16.9, is_epic=True),
            StageInfo("ger_3", "Mittelmosel", 7.4),
            StageInfo("ger_4", "Arena Panzerplatte", 2.8, is_sss=True),
        ),
    ),
    RallyInfo(
        rally_id="spain",
        name="RallyRACC Catalunya-Costa Daurada",
        country="Spain",
        flag="🇪🇸",
        aliases=("rallyracc", "catalunya", "costa daurada", "spain", "rally spain"),
        stages=(
            StageInfo("esp_1", "Bot", 10.2),
            StageInfo("esp_2", "La Figuera", 14.1),
            StageInfo("esp_3", "El Montmell", 18.5, is_epic=True),
            StageInfo("esp_4", "Barcelona", 3.2, is_sss=True),
        ),
    ),
    RallyInfo(
        rally_id="wales",
        name="Dayinsure Wales Rally GB",
        country="United Kingdom",
        flag="🇬🇧",
        aliases=("dayinsure wales rally gb", "wales rally gb", "wales", "rally gb"),
        stages=(
            StageInfo("gb_1", "Hafren", 13.8),
            StageInfo("gb_2", "Great Orme", 6.2),
            StageInfo("gb_3", "Hafren 2", 11.4),
            StageInfo("gb_4", "Dyfi", 17.6, is_epic=True),
        ),
    ),
    RallyInfo(
        rally_id="australia",
        name="Kennards Hire Rally Australia",
        country="Australia",
        flag="🇦🇺",
        aliases=("kennards hire rally australia", "rally australia", "australia", "kennards"),
        stages=(
            StageInfo("aus_1", "Baker's Creek", 9.4),
            StageInfo("aus_2", "Nambucca", 19.8, is_epic=True),
            StageInfo("aus_3", "Valla 16", 12.3),
            StageInfo("aus_4", "Coffs", 1.8, is_sss=True),
        ),
    ),
)

CAR_CLASSES: tuple[tuple[str, tuple[str, ...]], ...] = (
    (
        "WRC (Premier)",
        (
            "Ford Fiesta WRC",
            "Hyundai i20 Coupe WRC",
            "Toyota Yaris WRC",
            "Citroën C3 WRC",
        ),
    ),
    (
        "WRC 2 (R5)",
        (
            "Škoda Fabia R5",
            "Ford Fiesta R5",
            "Peugeot 208 T16 R5",
        ),
    ),
    (
        "Junior WRC",
        ("Ford Fiesta R2",),
    ),
)

CAR_SYNONYMS: dict[str, tuple[str, str]] = {
    "fiesta wrc": ("Ford Fiesta WRC", "WRC (Premier)"),
    "ford fiesta wrc": ("Ford Fiesta WRC", "WRC (Premier)"),
    "m sport": ("Ford Fiesta WRC", "WRC (Premier)"),
    "i20 coupe wrc": ("Hyundai i20 Coupe WRC", "WRC (Premier)"),
    "hyundai i20": ("Hyundai i20 Coupe WRC", "WRC (Premier)"),
    "yaris wrc": ("Toyota Yaris WRC", "WRC (Premier)"),
    "toyota yaris": ("Toyota Yaris WRC", "WRC (Premier)"),
    "gazoo racing": ("Toyota Yaris WRC", "WRC (Premier)"),
    "c3 wrc": ("Citroën C3 WRC", "WRC (Premier)"),
    "citroen c3": ("Citroën C3 WRC", "WRC (Premier)"),
    "fabia r5": ("Škoda Fabia R5", "WRC 2 (R5)"),
    "skoda fabia": ("Škoda Fabia R5", "WRC 2 (R5)"),
    "fiesta r5": ("Ford Fiesta R5", "WRC 2 (R5)"),
    "208 t16": ("Peugeot 208 T16 R5", "WRC 2 (R5)"),
    "peugeot 208": ("Peugeot 208 T16 R5", "WRC 2 (R5)"),
    "fiesta r2": ("Ford Fiesta R2", "Junior WRC"),
    "junior wrc": ("Ford Fiesta R2", "Junior WRC"),
}

# Official 2017 WRC 7 driver roster -> (car_name, car_class)
DRIVER_TO_CAR: dict[str, tuple[str, str]] = {
    # M-Sport World Rally Team (Ford Fiesta WRC)
    "sebastien ogier": ("Ford Fiesta WRC", "WRC (Premier)"),
    "ogier": ("Ford Fiesta WRC", "WRC (Premier)"),
    "ott tanak": ("Ford Fiesta WRC", "WRC (Premier)"),
    "tanak": ("Ford Fiesta WRC", "WRC (Premier)"),
    "elfyn evans": ("Ford Fiesta WRC", "WRC (Premier)"),
    "evans": ("Ford Fiesta WRC", "WRC (Premier)"),
    "mads ostberg": ("Ford Fiesta WRC", "WRC (Premier)"),
    "ostberg": ("Ford Fiesta WRC", "WRC (Premier)"),
    "lorenzo bertelli": ("Ford Fiesta WRC", "WRC (Premier)"),
    # Hyundai Motorsport (Hyundai i20 Coupe WRC)
    "thierry neuville": ("Hyundai i20 Coupe WRC", "WRC (Premier)"),
    "neuville": ("Hyundai i20 Coupe WRC", "WRC (Premier)"),
    "dani sordo": ("Hyundai i20 Coupe WRC", "WRC (Premier)"),
    "sordo": ("Hyundai i20 Coupe WRC", "WRC (Premier)"),
    "hayden paddon": ("Hyundai i20 Coupe WRC", "WRC (Premier)"),
    "paddon": ("Hyundai i20 Coupe WRC", "WRC (Premier)"),
    "andreas mikkelsen": ("Hyundai i20 Coupe WRC", "WRC (Premier)"),
    # Toyota Gazoo Racing WRT (Toyota Yaris WRC)
    "jari matti latvala": ("Toyota Yaris WRC", "WRC (Premier)"),
    "latvala": ("Toyota Yaris WRC", "WRC (Premier)"),
    "juho hanninen": ("Toyota Yaris WRC", "WRC (Premier)"),
    "hanninen": ("Toyota Yaris WRC", "WRC (Premier)"),
    "esapekka lappi": ("Toyota Yaris WRC", "WRC (Premier)"),
    "lappi": ("Toyota Yaris WRC", "WRC (Premier)"),
    # Citroën Total Abu Dhabi WRT (Citroën C3 WRC)
    "kris meeke": ("Citroën C3 WRC", "WRC (Premier)"),
    "meeke": ("Citroën C3 WRC", "WRC (Premier)"),
    "craig breen": ("Citroën C3 WRC", "WRC (Premier)"),
    "breen": ("Citroën C3 WRC", "WRC (Premier)"),
    "stephane lefebvre": ("Citroën C3 WRC", "WRC (Premier)"),
    "lefebvre": ("Citroën C3 WRC", "WRC (Premier)"),
    "khalid al qassimi": ("Citroën C3 WRC", "WRC (Premier)"),
    # WRC 2 (R5)
    "pontus tidemand": ("Škoda Fabia R5", "WRC 2 (R5)"),
    "jan kopecky": ("Škoda Fabia R5", "WRC 2 (R5)"),
    "ole christian veiby": ("Škoda Fabia R5", "WRC 2 (R5)"),
    "eric camilli": ("Ford Fiesta R5", "WRC 2 (R5)"),
    "teemu suninen": ("Ford Fiesta R5", "WRC 2 (R5)"),
    "gus greensmith": ("Ford Fiesta R5", "WRC 2 (R5)"),
}

# Only unambiguous weather words (no 3-letter words like 'ice'/'wet'/'dry' that collide with OCR noise)
WEATHER_PATTERNS: tuple[tuple[str, tuple[str, ...]], ...] = (
    ("Heavy Rain", ("heavy rain", "thunderstorm", "downpour")),
    ("Rain", ("rainy", "rainfall", "showers", "light rain")),
    ("Snow / Ice", ("snowy", "snowfall", "blizzard", "snowstorm")),
    ("Fog / Mist", ("foggy", "misty", "dense fog")),
    ("Night", ("night stage", "midnight")),
    ("Dusk / Sunset", ("sunset", "dusk", "twilight", "evening")),
    ("Overcast / Cloudy", ("overcast", "cloudy")),
    ("Clear / Sunny", ("sunny", "clear sky", "midday", "morning")),
)

_NON_ALNUM_RE = re.compile(r"[^a-z0-9]+")


def normalize_text(text: str) -> str:
    """Fold accents/diacritics, lowercase, and collapse punctuation into single spaces."""
    decomposed = unicodedata.normalize("NFKD", text)
    ascii_only = "".join(ch for ch in decomposed if not unicodedata.combining(ch))
    return _NON_ALNUM_RE.sub(" ", ascii_only.lower()).strip()


def format_millis(millis: int) -> str:
    if millis <= 0:
        return "00:00.000"
    minutes = millis // 60000
    rem = millis % 60000
    seconds = rem // 1000
    ms = rem % 1000
    return f"{minutes:02d}:{seconds:02d}.{ms:03d}"


def match_rally(text: str) -> Optional[RallyInfo]:
    """Identify a WRC 7 rally from raw OCR text."""
    norm = normalize_text(text)
    if not norm:
        return None
    padded = f" {norm} "
    best: Optional[tuple[float, RallyInfo]] = None
    for rally in RALLIES:
        candidates = (normalize_text(rally.name), normalize_text(rally.country), *rally.aliases)
        for cand in candidates:
            if not cand or len(cand) < 4:
                continue
            if f" {cand} " in padded:
                score = 1.0 + len(cand) / 100.0
                if best is None or score > best[0]:
                    best = (score, rally)
    if best is not None:
        return best[1]

    # Line-level fuzzy match for OCR typos
    for line in text.splitlines():
        nline = normalize_text(line)
        if len(nline) < 5:
            continue
        for rally in RALLIES:
            r_norm = normalize_text(rally.name)
            ratio = difflib.SequenceMatcher(None, nline, r_norm).ratio()
            if ratio >= 0.78 and (best is None or ratio > best[0]):
                best = (ratio, rally)
    return best[1] if best else None


def match_stage_and_rally(
    text: str,
    hint_rally: Optional[RallyInfo] = None,
) -> tuple[Optional[RallyInfo], Optional[StageInfo], float]:
    """Match a WRC 7 stage (and its parent rally) from raw OCR text.

    Returns (rally, stage, confidence) where confidence is in [0.0, 1.0].
    """
    detected_rally = match_rally(text) or hint_rally
    norm_full = normalize_text(text)
    if not norm_full:
        return detected_rally, None, 0.0

    padded_full = f" {norm_full} "
    lines = [normalize_text(line) for line in text.splitlines() if len(normalize_text(line)) >= 3]

    # Sort stages longest-first so "Hafren 2" wins over "Hafren" when "Hafren 2" is present
    all_pairs: list[tuple[RallyInfo, StageInfo]] = []
    for rally in RALLIES:
        for stage in rally.stages:
            all_pairs.append((rally, stage))
    all_pairs.sort(key=lambda pair: len(normalize_text(pair[1].name)), reverse=True)

    best_match: Optional[tuple[float, RallyInfo, StageInfo]] = None

    for rally, stage in all_pairs:
        s_norm = normalize_text(stage.name)
        if not s_norm:
            continue
        rally_bonus = 0.08 if (detected_rally and rally.rally_id == detected_rally.rally_id) else 0.0

        # 1. Whole-word exact containment (be careful with ultra-short stage names like "Bot" or "Knon")
        if len(s_norm) >= 5 and f" {s_norm} " in padded_full:
            score = 0.96 + rally_bonus + min(len(s_norm), 30) * 0.001
            if best_match is None or score > best_match[0]:
                best_match = (score, rally, stage)
            continue

        # Short names ("Bot", "Fafe", "Knon", "Dyfi") require either exact line match or rally match
        if len(s_norm) < 5:
            if any(line == s_norm for line in lines):
                score = 0.92 + rally_bonus
                if best_match is None or score > best_match[0]:
                    best_match = (score, rally, stage)
                continue
            if detected_rally and rally.rally_id == detected_rally.rally_id and f" {s_norm} " in padded_full:
                score = 0.95
                if best_match is None or score > best_match[0]:
                    best_match = (score, rally, stage)
                continue

        # 2. Hyphenated stage half-name match (e.g. "El Condor" or "La Bollene Vesubie")
        parts = [normalize_text(p) for p in stage.name.split("-") if len(normalize_text(p)) >= 6]
        for part in parts:
            if f" {part} " in padded_full:
                score = 0.87 + rally_bonus
                if best_match is None or score > best_match[0]:
                    best_match = (score, rally, stage)

        # 3. Line-by-line fuzzy matching for OCR character errors (e.g. "Ouninpohia", "KrukIanki")
        if len(s_norm) >= 5:
            s_tokens = s_norm.split()
            for line in lines:
                ratio = difflib.SequenceMatcher(None, line, s_norm).ratio()
                if ratio >= 0.78:
                    score = ratio + rally_bonus
                    if best_match is None or score > best_match[0]:
                        best_match = (score, rally, stage)
                elif len(line) > len(s_norm) + 2:
                    # Sliding token window inside a longer header line like "SS3 OUNINPOHJA 15.3 KM"
                    l_tokens = line.split()
                    win = len(s_tokens)
                    for i in range(0, max(1, len(l_tokens) - win + 1)):
                        chunk = " ".join(l_tokens[i : i + win])
                        c_ratio = difflib.SequenceMatcher(None, chunk, s_norm).ratio()
                        if c_ratio >= 0.80:
                            score = c_ratio + rally_bonus
                            if best_match is None or score > best_match[0]:
                                best_match = (score, rally, stage)

    if best_match is not None:
        return best_match[1], best_match[2], min(best_match[0], 1.0)
    return detected_rally, None, 0.0


def match_car(text: str) -> tuple[Optional[str], Optional[str]]:
    """Match an official WRC 7 car & class from raw OCR text."""
    norm = normalize_text(text)
    if not norm:
        return None, None
    padded = f" {norm} "
    # Check exact car names first (longer names first)
    for car_class, cars in CAR_CLASSES:
        for car in sorted(cars, key=len, reverse=True):
            c_norm = normalize_text(car)
            if f" {c_norm} " in padded:
                return car, car_class
    # Check team/short synonyms
    for key, (car, car_class) in sorted(CAR_SYNONYMS.items(), key=lambda kv: len(kv[0]), reverse=True):
        if f" {key} " in padded:
            return car, car_class
    return None, None


def match_driver_car(text: str) -> tuple[Optional[str], Optional[str]]:
    """Resolve an official 2017 WRC 7 driver name (e.g. from the green player row) to their car."""
    norm = normalize_text(text)
    if not norm:
        return None, None
    padded = f" {norm} "
    for driver_key, (car, car_class) in sorted(DRIVER_TO_CAR.items(), key=lambda kv: len(kv[0]), reverse=True):
        if f" {driver_key} " in padded:
            return car, car_class
    # Fuzzy match for accented names like "Sebastien Ogier" / "Ott Tanak"
    for driver_key, (car, car_class) in sorted(DRIVER_TO_CAR.items(), key=lambda kv: len(kv[0]), reverse=True):
        if " " in driver_key and difflib.SequenceMatcher(None, norm, driver_key).ratio() >= 0.78:
            return car, car_class
    return None, None


def match_weather(text: str) -> Optional[str]:
    """Match weather/time-of-day cues from WRC 7 loading/stage header text."""
    norm = normalize_text(text)
    if not norm:
        return None
    padded = f" {norm} "
    for label, keywords in WEATHER_PATTERNS:
        for kw in keywords:
            if f" {kw} " in padded:
                return label
    return None
