# claude-setup

Claude Code के मेरे rules, memory और helper files, जो अपने आप GitHub पर नहीं जाते, इस repo में रखे जाते हैं।
ये files `C:\Users\<user>\.claude\` में या projects की ignored files में रहती हैं। यह repo इन्हें GitHub पर रखता है, ताकि नए PC पर एक command से सब वापस आ जाए।

## इसमें क्या है

| Folder | क्या | PC पर कहाँ |
|---|---|---|
| `home/` | global `CLAUDE.md`, `settings.json`, 4 PM auto-push script + `config.json`, scheduled-task prompt | `~/.claude/` |
| `memory/` | Claude memory: R:\PersonalProject, R:\R&D, R:\beyond_monetary | `~/.claude/projects/<key>/memory/` |
| `windows-tasks/` | Task Scheduler tasks (4 PM push, 15:50 session sync, lab day shift, TradingBrain) | Task Scheduler |
| `projects/repos.json` | मेरे सारे GitHub projects, उनकी branch और worktrees | `R:\PersonalProject\` |
| `projects/<project>/` | project की local-only files, जैसे MoneyControl-lab की `CLAUDE.local.md` और `.claude/settings.local.json` (deny rules) | उस project में |
| `skills-setup/` | चुने हुए Claude skills दूसरे PC या Mac पर लगाने की guide और scripts ([PLAN.md](skills-setup/PLAN.md) से शुरू करो, बारीकी [SETUP.md](skills-setup/SETUP.md) में) | हाथ से चलाओ, `install.ps1` इसे नहीं चलाता |

Project के अपने rules (`AGENTS.md`, `CLAUDE.md`, `lab/CLAUDE.md`, `.githooks/`) उसी project के repo में हैं। वे clone के साथ अपने आप आ जाते हैं।

**यहाँ कभी नहीं जाता, क्योंकि यह repo public है:**
- `.env` और `.credentials.json`
- tokens और `redact_literals.local.txt`
- office का काम: Powerhouse Tracker task और F:\ projects की memory

इसके लिए `manifest.json` में सिर्फ़ वही files लिखी हैं जिन्हें copy करना है (allowlist)। `sync.ps1` हर file को secrets के लिए scan करता है।

## रोज़ अपने आप update

रोज़ 16:00 पर `auto-push.ps1` चलता है। वह पहले `sync.ps1` चलाता है (`config.json` → `setupSync`), फिर बाक़ी projects के साथ यह repo भी push करता है।
इसलिए नई memory या नया rule अगले दिन GitHub पर होता है।

हाथ से चलाना हो तो:

```powershell
powershell -ExecutionPolicy Bypass -File R:\PersonalProject\claude-setup\sync.ps1
```

नई global rule file या नया scheduled task जोड़ो तो उसे `manifest.json` में लिखो।

## नए PC पर setup (scratch से)

1. Git, GitHub CLI, Python और Node install करो। R: drive होनी चाहिए।
2. `gh auth login` करो, **RVarlekar** account से।
3. यह repo clone करो:
   ```powershell
   git clone https://github.com/RVarlekar/claude-setup.git R:\PersonalProject\claude-setup
   ```
4. पहले देख लो कि install क्या-क्या करेगा:
   ```powershell
   powershell -ExecutionPolicy Bypass -File R:\PersonalProject\claude-setup\install.ps1 -DryRun
   ```
5. फिर सच में install करो:
   ```powershell
   powershell -ExecutionPolicy Bypass -File R:\PersonalProject\claude-setup\install.ps1
   ```
   यह क्या करता है:
   - `~/.claude` के rules और memory वापस रखता है।
   - `R:\PersonalProject` में सारे projects clone करता है और worktrees (MoneyControl-lab वगैरह) बनाता है।
   - test hooks चालू करता है: `core.hooksPath=.githooks`
   - git push को RVarlekar account पर सेट करता है।
   - MoneyControl-lab की local files रखता है।
   - Windows tasks register करता है।

   जो file पहले से हो और अलग हो, उसका backup `~/.claude/backups/claude-setup-<time>/` में जाता है।

   Switches:
   - `-SkipClone`: projects clone नहीं करेगा।
   - `-SkipTasks`: Windows tasks register नहीं करेगा।
6. हर project का README देखो (venv, `npm ci`)। `.env` owner से लो, git से कभी नहीं।

कुछ tasks एक तय Python path इस्तेमाल करते हैं, जैसे `F:\Programs\Python\Python314`। वह path नए PC पर न हो तो `install.ps1` warning देगा। तब Task Scheduler में उस task का path ठीक कर देना।

`R:\R&D` अभी git repo नहीं है। उसकी memory और tasks यहाँ हैं, पर उसका code नहीं।
