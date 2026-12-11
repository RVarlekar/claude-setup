---
name: storage-on-r-drive
description: "For R:\\R&D work never download, install or cache anything on C: (C: is nearly full); use R:\\R&D (git-ignored .cache/ and .scratch/)"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 698f0a4f-e358-4127-bf00-2af3baf5109c
  modified: 2026-12-04T06:56:02.517Z
---

User rule (2026-12-03): for this project, nothing gets downloaded, installed or cached on C:. Use the project's drive and folder: caches in `R:\R&D\.cache\` (huggingface, uv, uv-python, pip, torch, tmp) and scratch work in `R:\R&D\.scratch\<name>\`. Both folders hold a `.gitignore` containing `*`, so git ignores them without touching the root .gitignore. Voice benchmark work lives in `R:\R&D\.scratch\voice-bench\`; source `env.sh` / `env.ps1` there to set HF_HOME, UV_CACHE_DIR and the other cache variables.

**Why:** C: had about 11–17 GB free (97 % used). Default caches (HF hub, uv cache about 10.7 GB, pip about 2.2 GB) and the Claude scratchpad all sit on C:.
**How to apply:** set the cache env vars explicitly in every command or script, and do not use the session scratchpad for large files. A side session cannot write `.claude/settings.local.json` (blocked by a hook), so the project-wide env block has to be added by the user or by the top session. Ollama (2026-12-04): user chose a central, fresh setup at `R:\ollama` (design still being agreed; localhost-only bind). All old Ollama programs/settings were removed (C:, F:\Ollama, CEH app, env vars, PATH); the 14 old models (36.9 GB) still sit in `R:\PersonalProject\CEH\.ollama\models` pending the user's decision, with Modelfiles + old settings backed up in `R:\ollama\backup\`. english-tutor, english-tutor-v2, qwen05b-base have unique weights (likely fine-tunes, not re-downloadable). Until reinstalled, nothing using Ollama works (e.g. voice tool Clean mode). Related: [[algo-trading-rnd-project]], [[voice-tool-design]].
