# 9 skill repos की जाँच (26 दिसंबर 2026)

> Research का रिकॉर्ड। क्या लगाना है, यह [PLAN.md](../PLAN.md) में है। Private project और PC की अंदरूनी बातें इस copy से हटाई गई हैं।

कुछ भी install, enable या run नहीं किया गया। हर repo का shallow clone scratchpad में बनाकर सिर्फ़ पढ़ा गया।
Evidence के links उसी commit पर हैं जो पढ़ा गया। मालिक के दिए 10 links में `tt-a1i/archify` दो बार था, इसलिए 9 अलग repos हैं।

## 1. पूरी table

| # | Repo (commit, version) | क्या है | अंदर क्या है | किस tool के लिए, license | इस PC पर overlap | मालिक के लिए उपयोग | जोखिम | Verdict |
|---|---|---|---|---|---|---|---|---|
| 1 | tt-a1i/archify (`61a8366a3cb5`, v3.4.0) | Code या विचार से diagram बनाने वाला skill | `archify` और `archify-pr` skills, Node CLI, 10 diagram types, Code Analysis | Claude Code, Codex, Cursor आदि; Apache-2.0 | **पहले से install है**, v3.4.0 | Trading flow, order lifecycle, DB के ERD, PR के diagrams | Diagram देते समय archify.si पर update check | **अपनाओ** (install है, कुछ करना नहीं) |
| 2 | nextlevelbuilder/ui-ux-pro-max-skill (`05005b894a4a`, v2.15.0) | UI/UX सलाह का local, search होने वाला data | 7 skills, CSV data, Python search scripts, `uipro` CLI, अलग `stack/` template | 20 platforms, Antigravity भी; MIT | `dataviz` (charts), Stitch MCP (UI design) | React + Tailwind dashboard, candlestick chart के नियम | `design` skill Gemini API को call करता है; `stack/` तीन MCP servers चालू करता है | **सिर्फ़ कुछ हिस्सा**: केवल `ui-ux-pro-max` folder |
| 3 | obra/superpowers (`522986dabe61`, v7.1.0) | पूरा development तरीका: brainstorm, plan, TDD, review | 15 skills, 1 SessionStart hook, 1 local server script | Claude Code, Antigravity, Codex, Cursor आदि; MIT | `/code-review`, plan mode, worktrees | A2A findings जाँचना, "done" से पहले सबूत | Hook हर session में सख़्त नियम डालता है; brainstorm page पर logo से telemetry | **सिर्फ़ कुछ हिस्सा**: 2 skills, plugin नहीं |
| 4 | mattpocock/skills (`688f28b1fffc`, v1.3.2) | छोटे, अलग-अलग चलने वाले engineering skills | 39 skills; plugin में 27 | Claude Code, Codex, Copilot; MIT | `/code-review` से नाम की टक्कर | Claude से Antigravity को handoff, plan पर सवाल, AGENTS.md की सफ़ाई | Setup skill `CLAUDE.md` बदलता है और GitHub labels बनाता है; git-guardrails इस PC पर काम नहीं करेगा | **सिर्फ़ कुछ हिस्सा**: 4 skills |
| 5 | anthropics/skills (`719bc4d77075`, release नहीं) | Anthropic के official example skills | 19 skills और 1 template | Claude Code, claude.ai; 19 में से 18 skills Apache-2.0 | docx, pdf, pptx, xlsx, skill-creator, claude-api पहले से हैं | नया skill लिखने का नमूना | `webapp-testing` local server चलाता है; कोई hook नहीं | **सिर्फ़ पढ़ने के लिए** |
| 6 | DietrichGebert/ponytail (`c01848810e99`, v5.4.0) | "सबसे कम code" वाला नियम | 7 skills, 3 hooks, prompt के ऊपर एक band, statusline scripts | Claude Code, Antigravity CLI, Codex आदि; MIT | `/code-review`, `/simplify` | Change का review: bug, जोखिम, load, और फ़ालतू code | सबसे ज़्यादा अपने आप चलने वाला code; optional webhook | **सिर्फ़ कुछ हिस्सा**: `ponytail-review`, plugin नहीं |
| 7 | Graphify-Labs/graphify (`93060102f482`, v0.9.133) | Codebase से query होने वाला knowledge graph | 1 skill, Python CLI, 3 hooks, 1 MCP server | 20+ assistants; Apache-2.0 | Archify का Code Analysis | "यह function कौन बुलाता है" जैसे सवाल | Plugin हर Bash/Grep/Read/Glob पर `uvx` चलाता है; docs model को जाते हैं | **सिर्फ़ कुछ हिस्सा**: बाद में code-only trial |
| 8 | addyosmani/agent-skills (`702dac3bb228`, 0.6.21) | Spec से ship तक के 26 skills | 26 skills, 5 agents, 10 commands, hook scripts (अपने आप चालू नहीं) | Claude Code, Antigravity, Gemini, Codex आदि; MIT | `/code-review`, `/security-review`, `/simplify`, `/ship` | `doubt-driven-development` का विचार A2A के लिए | बहुत सारे overlap; hook scripts को `jq` चाहिए | **सिर्फ़ पढ़ने के लिए** |
| 9 | ComposioHQ/awesome-claude-skills (`be2a406907db`, release नहीं) | Skills की सूची और Composio service का प्रचार | 832 एक जैसे app-automation skills और करीब 32 अलग skills | Claude आदि; root पर LICENSE file नहीं | #5 के skills की पुरानी copies | लगभग कुछ नहीं | API key माँगता है; एक skill chat history पढ़कर Slack भेजता है | **छोड़ दो** |

## 2. हर repo का सबूत

### 1. tt-a1i/archify: अपनाओ (पहले से install है)
- **Version और source पक्का:** `~/.claude/skills/archify/skill-release.json` में version 3.4.0 और source `https://github.com/tt-a1i/archify` है। Installed folder की repo के आज के `archify/` folder से `diff -rq` की: **कोई अंतर नहीं**। Folder की तारीख 24 दिसंबर 2026 है।
- `archify-pr` नाम का साथी skill repo में है, पर इस PC पर अलग से install नहीं है। PR diagrams का रास्ता मुख्य skill में भी है (`references/pr-review.md`)।
- **Network:** `finalize` और `deliver` हर बार `https://archify.si/skill-updates/archify/stable.json` से update देखते हैं। खुद update नहीं करता (SKILL.md: "never install or update on your own initiative")। बंद करना हो तो environment में `ARCHIFY_UPDATE_CHECK_DISABLED=1`। Brand link देने पर logo भी download करता है।
- **Hook नहीं है।**
- Evidence: [skill-release.json](https://github.com/tt-a1i/archify/blob/61a8366a3cb5/archify/skill-release.json), [check-update.mjs](https://github.com/tt-a1i/archify/blob/61a8366a3cb5/archify/scripts/check-update.mjs), [SKILL.md](https://github.com/tt-a1i/archify/blob/61a8366a3cb5/archify/SKILL.md)

### 2. nextlevelbuilder/ui-ux-pro-max-skill: सिर्फ़ `ui-ux-pro-max` folder
- Skills: banner-design, brand, design, design-system, slides, ui-styling, ui-ux-pro-max।
- **क्यों काम का:** data में "Financial Dashboard" और "Stock / Trading OHLC" (candlestick) की अलग entries हैं, और `react` व `html-tailwind` stacks भी। Project का frontend React 19 + Tailwind 4 + lightweight-charts है।
- **क्यों पूरा नहीं:** `design` skill के scripts Gemini API key माँगते हैं; `ui-styling` shadcn/ui मानकर चलता है, जो project में नहीं है; `stack/.mcp.json` Playwright, Chrome DevTools और shadcn के `@latest` packages `npx -y` से चलाता है।
- **चलने वाला code:** मुख्य skill के Python scripts (`search.py`, `core.py`) local CSV पढ़ते हैं। इनमें network call नहीं मिली; `preview.py` का बनाया HTML page browser में Google Fonts से font लेता है। Network वाले code के निशान `design` और `design-system` skills के scripts में मिले, जिन्हें नहीं लेना है। Hook नहीं है।
- `uipro init` CLI की जगह folder copy करना बेहतर है। Antigravity `.agents/skills/` या `~/.agents/skills/` से पढ़ता है, यह README में लिखा है।
- Evidence: [charts.csv](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill/blob/05005b894a4a/.claude/skills/ui-ux-pro-max/data/charts.csv), [generate.py](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill/blob/05005b894a4a/.claude/skills/design/scripts/cip/generate.py), [stack/.mcp.json](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill/blob/05005b894a4a/stack/.mcp.json)

### 3. obra/superpowers: सिर्फ़ 2 skills
- Skills: brainstorming, diagnosing-superpowers, dispatching-parallel-agents, executing-plans, finishing-a-development-branch, receiving-code-review, requesting-code-review, subagent-driven-development, systematic-debugging, test-driven-development, using-git-worktrees, using-superpowers, verification-before-completion, writing-plans, writing-skills।
- **ये दो लो:** `verification-before-completion` (ताज़ा test output के बिना "done" नहीं) और `receiving-code-review` (review की बात मानने से पहले code में जाँचो)। दोनों एक-एक file के हैं, कोई script नहीं। ये AGENTS.md के testing और review नियमों से मेल खाते हैं।
- **Plugin क्यों नहीं:**
  - SessionStart hook हर session (startup, clear, compact) में यह नियम डालता है कि 1% संभावना पर भी skill चलाना ज़रूरी है, सवाल पूछने से पहले भी। 17:00 की deadline में यह काम धीमा करेगा।
  - TDD skill कहता है कि test से पहले लिखा code मिटाकर फिर से शुरू करो।
  - Brainstorming और plans `docs/superpowers/` में जाते हैं, जबकि इस project की जगह `docs/handover/` है।
- **Telemetry:** brainstorming के browser page का logo primeradiant.com से आता है और version बताता है। `SUPERPOWERS_DISABLE_TELEMETRY=1` से बंद होता है। ऊपर के दो skills में यह नहीं है।
- Evidence: [hooks.json](https://github.com/obra/superpowers/blob/522986dabe61/hooks/hooks.json), [using-superpowers](https://github.com/obra/superpowers/blob/522986dabe61/skills/using-superpowers/SKILL.md), [TDD](https://github.com/obra/superpowers/blob/522986dabe61/skills/test-driven-development/SKILL.md), [README telemetry](https://github.com/obra/superpowers/blob/522986dabe61/README.md#visual-companion-telemetry)

### 4. mattpocock/skills: सिर्फ़ 4 skills
- Engineering (20): ask-matt, code-review, codebase-design, diagnosing-bugs, domain-modeling, grill-with-docs, implement, implement-spec, improve-codebase-architecture, pr, prototype, research, retro, setup-matt-pocock-skills, tdd, to-spec, to-tickets, triage, wayfinder, wizard। Productivity (7): grill-me, grilling, handoff, teach, to-questionnaire, wait-what, writing-for-agents। Misc (3) और in-progress (9) plugin में नहीं हैं।
- **ये चार लो:**
  - `handoff`: चल रही बातचीत का सार, ताकि Antigravity या नया session काम उठा सके। Secrets हटाने का नियम इसमें लिखा है।
  - `grilling` और `grill-me`: plan बनाने से पहले, सुझाए गए जवाब के साथ सवाल।
  - `writing-for-agents`: AGENTS.md और CLAUDE.md को छोटा और साफ़ रखने के नियम।
- **ध्यान दो:** `handoff` file को `%TEMP%` में लिखता है। AGENTS.md कहता है कि अंतिम plan या decision सिर्फ़ tool के folder में न रहे, इसलिए पक्की बातें `docs/handover/` में ही जानी चाहिए।
- **ये मत लो:**
  - `setup-matt-pocock-skills`: `CLAUDE.md` में नया section जोड़ता है और GitHub पर labels बनाता है।
  - `code-review`: नाम Claude के अपने `/code-review` जैसा है, और setup वाले issue tracker पर टिका है।
  - `git-guardrails-claude-code`: इसका script `jq` से command पढ़ता है। **इस PC पर `jq` नहीं मिला**, तो command खाली रहेगी और कुछ नहीं रुकेगा, यानी झूठी सुरक्षा। और `jq` हो, तो यह हर `git push` रोकेगा।
- Claude Code plugin अपने आप update होता है (README), इसलिए 4 folders copy करना ज़्यादा सुरक्षित है।
- Evidence: [plugin.json](https://github.com/mattpocock/skills/blob/688f28b1fffc/.claude-plugin/plugin.json), [handoff](https://github.com/mattpocock/skills/blob/688f28b1fffc/skills/productivity/handoff/SKILL.md), [setup skill](https://github.com/mattpocock/skills/blob/688f28b1fffc/skills/engineering/setup-matt-pocock-skills/SKILL.md), [git-guardrails](https://github.com/mattpocock/skills/tree/688f28b1fffc/skills/misc/git-guardrails-claude-code)

### 5. anthropics/skills: सिर्फ़ पढ़ने के लिए
- Skills: academy-guide, algorithmic-art, brand-guidelines, canvas-design, claude-api, discernment-nudge, doc-coauthoring, docx, frontend-design, internal-comms, mcp-builder, pdf, pptx, skill-creator, slack-gif-creator, theme-factory, web-artifacts-builder, webapp-testing, xlsx।
- **पहले से है:** docx, pdf, pptx, xlsx और skill-creator `~/.claude/skills/synced/` में हैं; `claude-api` Claude Code की skill सूची में है।
- `frontend-design` अच्छा है, पर वह अनोखे design पर ज़ोर देता है। Data से भरे trading dashboard के लिए #2 बेहतर बैठता है, और UI के दो सलाहकार साथ रखने से सलाह टकराएगी। `webapp-testing` का काम app का built-in browser कर देता है।
- **License:** GitHub license नहीं दिखाता, क्योंकि root पर LICENSE नहीं है। Script से देखा: 19 में से 18 skills की `LICENSE.txt` में Apache License है; `doc-coauthoring` में license file नहीं है।
- `discernment-nudge` और `academy-guide` जवाबों के अंत में अपनी तरफ़ से सवाल या course जोड़ते हैं, ये मत लेना।
- Evidence: [README](https://github.com/anthropics/skills/blob/719bc4d77075/README.md), [marketplace.json](https://github.com/anthropics/skills/blob/719bc4d77075/.claude-plugin/marketplace.json), [frontend-design](https://github.com/anthropics/skills/blob/719bc4d77075/skills/frontend-design/SKILL.md)

### 6. DietrichGebert/ponytail: सिर्फ़ `ponytail-review`, plugin नहीं
- Skills: ponytail, ponytail-audit, ponytail-debt, ponytail-gain, ponytail-help, ponytail-review, ponytail-task-to-pr।
- **विचार अच्छा है:** पहले मौजूद code, फिर standard library, फिर सबसे छोटा काम करने वाला code। Validation, security और data loss वाली जाँच काटने की मनाही लिखी है। "53% कम code" वाले आँकड़े लेखक के अपने benchmark के हैं।
- **Plugin क्यों नहीं, यह इन 9 में सबसे ज़्यादा अपने आप चलता है:**
  - SessionStart, SubagentStart और UserPromptSubmit पर Node scripts चलते हैं।
  - `~/.claude/` में अपनी flag files लिखता है, और Claude से कहलवाता है कि `settings.json` में `powershell -ExecutionPolicy Bypass` वाली statusline जोड़ें।
  - Band हर turn का खर्च और task `~/.config/ponytail/band/` में लिखता है (default चालू)।
  - Board `cmd /c start` से खुलता है, जो तुम्हारे CLAUDE.local.md के "अलग console window नहीं" नियम से टकराता है।
  - Webhook default में खाली है, यानी अपने आप कुछ बाहर नहीं जाता। भरने पर हर turn का data उस address पर जाएगा।
- Evidence: [plugin.json](https://github.com/DietrichGebert/ponytail/blob/c01848810e99/.claude-plugin/plugin.json), [hooks](https://github.com/DietrichGebert/ponytail/blob/c01848810e99/hooks/claude-codex-hooks.json), [ponytail-activate.js](https://github.com/DietrichGebert/ponytail/blob/c01848810e99/hooks/ponytail-activate.js), [benchmark](https://github.com/DietrichGebert/ponytail/blob/c01848810e99/benchmarks/results/2026-10-07-agentic.md)

### 7. Graphify-Labs/graphify: बाद में code-only trial, plugin नहीं
- एक skill (`/graphify`), `graphifyy` Python package, MCP server, और 3 hooks।
- **उपयोग:** बड़े codebase में "कौन किसे बुलाता है" जैसे सवाल। Skill खुद कहता है कि एक-दो सवालों के लिए सादी search तेज़ है। Archify का Code Analysis पहले से है, इसलिए अभी ज़रूरत पक्की नहीं।
- **Plugin क्यों नहीं:** हर Bash, Grep, Read और Glob से पहले `uvx --from graphifyy[sql,mcp]==0.9.133` चलता है (10 seconds तक की सीमा)। पहली बार package PyPI से download होगा।
- **Data का जोखिम:** code local रहता है, पर docs, PDFs और images model को जाते हैं। AGENTS.md NSE का restricted data किसी model या cloud को देने से मना करता है, इसलिए trial में `--code-only` और `GRAPHIFY_BACKEND=none` दोनों ज़रूरी हैं। `.env` जैसी files छोड़ने का code इसमें है, पर उसे चलाकर नहीं परखा।
- README कहता है telemetry नहीं है; package की ऊपरी `.py` files में खोज करने पर भी नहीं मिला। CLI अपनी paid cloud service का प्रचार दिखाता है।
- `graphify-out/` folder बनता है; trial repo की अलग copy पर हो, असली project में नहीं।
- Evidence: [hooks.json](https://github.com/Graphify-Labs/graphify/blob/93060102f482/hooks/hooks.json), [plugin.json](https://github.com/Graphify-Labs/graphify/blob/93060102f482/.claude-plugin/plugin.json), [README privacy](https://github.com/Graphify-Labs/graphify/blob/93060102f482/README.md#privacy)

### 8. addyosmani/agent-skills: सिर्फ़ पढ़ने के लिए
- Skills: accessibility-engineering, api-and-interface-design, browser-testing-with-devtools, ci-cd-and-automation, code-review-and-quality, code-simplification, constraint-driven-development, context-engineering, debugging-and-error-recovery, deprecation-and-migration, documentation-and-adrs, doubt-driven-development, frontend-ui-engineering, git-workflow-and-versioning, idea-refine, incremental-implementation, interview-me, observability-and-instrumentation, performance-optimization, planning-and-task-breakdown, security-and-hardening, shipping-and-launch, source-driven-development, spec-driven-development, test-driven-development, using-agent-skills।
- Agents: accessibility-auditor, code-reviewer, security-auditor, test-engineer, web-performance-auditor।
- **क्यों install नहीं:** 26 descriptions हर session के context में जुड़ेंगे, और ज़्यादातर काम Claude के अपने `/code-review`, `/security-review`, `/simplify` और #3, #4 के skills से हो जाता है। `/ship` और `/review` के नाम भी मिलते हैं।
- **पढ़ने लायक:** `doubt-driven-development` (नया, ताज़ा context वाला reviewer फ़ैसले को ग़लत साबित करने की कोशिश करे)। Antigravity न हो तब A2A review के लिए यही तरीका काम आता है।
- **Hooks:** plugin में `hooks.json` नहीं है और `plugin.json` कोई hook नहीं जोड़ता, यानी अपने आप कुछ नहीं चलता। `simplify-ignore.sh` चालू करने पर disk की files में बदलाव करता है, उसे मत लगाना।
- Evidence: [plugin.json](https://github.com/addyosmani/agent-skills/blob/702dac3bb228/.claude-plugin/plugin.json), [doubt-driven-development](https://github.com/addyosmani/agent-skills/blob/702dac3bb228/skills/doubt-driven-development/SKILL.md), [session-start.sh](https://github.com/addyosmani/agent-skills/blob/702dac3bb228/hooks/session-start.sh)

### 9. ComposioHQ/awesome-claude-skills: छोड़ दो
- `composio-skills/` में 832 skills हैं और सभी Rube MCP (Composio की service) पर टिके हैं: Gmail, Slack, GitHub जैसे accounts उनके server से जुड़ते हैं।
- बाकी में artifacts-builder, changelog-generator, file-organizer, invoice-organizer, langsmith-fetch, lead-research-assistant, video-downloader, webapp-testing जैसे skills हैं। कई Anthropic के skills की copies हैं, जो #5 में ताज़ा मिलते हैं।
- **जोखिम:**
  - `connect-apps-plugin` का setup chat में API key माँगता है और उसे सादे text में `~/.mcp.json` में लिखता है।
  - `developer-growth-analysis` `~/.claude/history.jsonl` पढ़ता है और report Slack पर भेजता है।
  - License: README Apache 2.0 कहता है पर root पर LICENSE file नहीं है। `document-skills/docx` की copy "All rights reserved" वाली है, यानी public repo में नहीं डाल सकते।
- आख़िरी commit 24 जुलाई 2026 का है। Trading app के काम का कुछ नहीं मिला।
- Evidence: [setup.md](https://github.com/ComposioHQ/awesome-claude-skills/blob/be2a406907db/connect-apps-plugin/commands/setup.md), [developer-growth-analysis](https://github.com/ComposioHQ/awesome-claude-skills/blob/be2a406907db/developer-growth-analysis/SKILL.md), [docx LICENSE](https://github.com/ComposioHQ/awesome-claude-skills/blob/be2a406907db/document-skills/docx/LICENSE.txt)

## 3. (इस PC की जानकारी, हटाई गई)

## 4. `claude-setup` (PUBLIC) में जोड़ने से पहले

1. **`settings.json` पहले से `manifest.json` की `homeFiles` में है और 16:00 के auto-push में public होता है।** Plugin enable करने से यह file बदलती है, इसलिए plugin का नाम और उसकी settings भी public हो सकती हैं। Webhook URL या token जैसी कोई चीज़ उसमें नहीं होनी चाहिए। यही एक और वजह है कि plugin की जगह skill folder copy करना बेहतर है।
2. Skills के folders अभी manifest में नहीं हैं, यानी नए PC पर archify भी वापस नहीं आएगा। पूरी files डालने की जगह repo का नाम, commit और folder लिखना काफ़ी है।
3. Files डालनी ही हों तो साथ में मूल LICENSE (और Apache वाले में NOTICE) रखो। "All rights reserved" वाली files मत डालो (देखो #9)।
4. डालने से पहले देखो: कोई secret, office का नाम या code, या निजी जानकारी skill में न जुड़ी हो। `sync.ps1` की secret जाँच सिर्फ़ pattern पर है, office की जानकारी नहीं पकड़ेगी।

## 5. क्या जाँचा नहीं गया (not checked)

- हर repo की हर line नहीं पढ़ी। Manifests, hooks, README के ज़रूरी हिस्से, सुझाए गए skills और network/चलने वाले code की खोज पढ़ी। वजह: 9 repos में 7,000 से ज़्यादा files हैं।
- कोई skill, script या hook चलाया नहीं गया (नियम यही था), इसलिए Windows पर असली व्यवहार और गति नहीं परखी।
- npm और PyPI के packages (`ui-ux-pro-max-cli`, `graphifyy`) का code GitHub वाले code से मिलाया नहीं।
- #9 की README में दिए बाहर के repos नहीं खोले।
- Antigravity में ये skills सच में चलते हैं या नहीं, यह सिर्फ़ repos के docs से लिया है।

## 6. Install के सवाल (हर एक के लिए अलग हाँ चाहिए)

| सवाल | क्या होगा | मेरी सलाह |
|---|---|---|
| A. #3 से `verification-before-completion` और `receiving-code-review` | 2 folders `~/.claude/skills/` में copy | हाँ |
| B. #4 से `handoff`, `grilling`, `grill-me`, `writing-for-agents` | 4 folders copy | हाँ |
| C. #2 से सिर्फ़ `ui-ux-pro-max` | 1 folder copy, local Python scripts के साथ | हाँ, जब UI का काम हो |
| D. #6 से `ponytail-review` | 1 folder copy (1 file, कोई script नहीं) | अभी नहीं, `/code-review` और `/simplify` पहले से हैं |
| E. #7 का code-only trial | `graphifyy` package install, repo की अलग copy पर | अभी नहीं |

#1 install है। #5, #8 और #9 से कुछ install नहीं करना।
