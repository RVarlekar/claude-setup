---
name: voice-tool-design
description: "Local Hindi/Hinglish/English STT+TTS tool for R:\\R&D: user's stated needs (2026-12-02) and measured engine results; design awaiting go-ahead"
metadata:
  node_type: memory
  type: project
  originSessionId: 698f0a4f-e358-4127-bf00-2af3baf5109c
  modified: 2026-12-02T15:19:10.206Z
---

User's answers (2026-12-02): wants all four uses (voice typing into any app, dictating notes into R:\R&D, reports read aloud, transcribing recordings); all interfaces (tray + global hotkey, CLI, local web UI); **accuracy over speed**; a ready Hindi voice now, **own-voice cloning later** (future feature); every STT/TTS input and output stored in PostgreSQL (schema `voice` in `trading_brain`, audio files on disk with path + sha256). User postponed recording their own test sentences.

Measured on this PC (details: shared notes `voice-tool-benchmarks-2026-12-02.md`): Hindi STT best = IndicConformer-hi ONNX (WER 10.7 %, 22x) and Nemotron-3.5 streaming (11.0 %, 8.5x, also English); Whisper turbo Hindi is weak (26 %). All Hindi models write English words in Devanagari; Whisper + mixed-script prompt keeps 62 % of them in Latin but is slow (1.2x). TTS: Supertonic 3 most intelligible across hi/Hinglish/en (8x, 139 MB); Kokoro good English, breaks on Hinglish. Qwen3-TTS has no Hindi.

**Why:** design must follow the user's free/local rule ([[algo-trading-rnd-project]]).
**How to apply:** Windows EcoQoS throttles background Python ~3x; any long-running voice or collector process must opt out (SetProcessInformation ProcessPowerThrottling). Do not build before the user approves the design.

Own-voice test (2026-12-03, 13 sentences, scratch now in R:\R&D\.scratch\voice-bench): Hindi best = IndicConformer (WER 12 %); Hinglish + English best = Whisper turbo, language auto + style prompt (Hinglish WER 24 %, 69 % English in Latin; English WER 24 %), Hindi weak (33 %). Whisper LID routed 13/13 correctly (Hinglish detected as hi). VAD hurt. Local LLM fix-up: gemma3:4b unsafe (translated to Russian/Hindi, invented text, changed meaning); qwen3:8b fusion of IndicConformer+Whisper best on Hindi (11 %) and English (22 %) but kept English in Devanagari. User's English is not fluent; wants fluent output in both languages. Open question: script for English words in Hindi sentences.

User decision (2026-12-03): script of English words inside Hindi = a UI option chosen by the user (Latin / Devanagari / Auto). Auto rule from the user: mostly Hindi and English badly recognised -> keep Devanagari; English reasonably right or ~50-50 mix -> Latin.

Suggestion decisions (2026-12-03): wants glossary + learning from own corrections + later fine-tuning on own voice; Clean (LLM fluency, qwen3:8b) mode in Phase 1; push-to-talk, private mode, number formatting in Phase 1; preview-before-paste: likes both "always" and "Clean-mode only" -> make it a setting (proposed default Always, because the preview edit box is where corrections for learning are captured).

Build status (2026-12-03): user approved Phase 1; phase 1a built in R:\R&D\tools\voice (package voicetool, venv .venv, README) with data in R:\R&D\voice-data (self-ignored). Service 127.0.0.1:8770, tray F9 dictate / F10 note, preview (WebView2), CLI `voice`. DB: no DATABASE_URL exists yet (brain/.env missing); tool spools to voice-data/spool.jsonl until the user writes VOICE_DATABASE_URL in tools/voice/.env. Pipeline on own voice (auto): Hindi 12 %, Hinglish 25 % (56 % English in Latin), English 22 % WER, ~7.5 s per 10 s clip. Phase 1b pending: Clean mode (qwen3:8b), correction-learning, number format, Supertonic TTS read-aloud, web UI, glossary from kb.
