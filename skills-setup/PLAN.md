# Plan: असली machine पर skills का setup

यह plan उस machine के लिए है जहाँ रोज़ का काम होगा। जिस PC पर यह लिखा गया, वहाँ कुछ install नहीं करना है।
लक्ष्य: काम के skills, कम से कम tokens।

## कुल खर्च

| हिस्सा | कहाँ लगेगा | Skills | हर session |
|---|---|---|---|
| A. सबके लिए | `~/.claude/skills` | 11 | करीब 560 tokens |
| B. MoneyControl के लिए | उस project का `.claude/skills` | 3 | करीब 300 tokens, सिर्फ़ उसी project में |

पूरी SKILL.md तभी पढ़ी जाती है जब skill काम में आता है।

## Steps

हर step के बाद उसकी जाँच करो। जाँच पास न हो तो वहीं रुक जाओ।

- [ ] **1. तैयारी।** Git और Claude Code चाहिए; `lookahead-audit` के लिए Python 3.11+, numpy और pandas भी।
  जाँच: `git --version` और `claude --version` जवाब देते हैं।
- [ ] **2. यह repo लाओ**, किसी दूसरे project के folder के अंदर नहीं:

  ```
  git clone https://github.com/RVarlekar/claude-setup.git
  ```

  पहले से है तो उसके अंदर `git pull`। आगे के commands `claude-setup/skills-setup` से चलाओ।
- [ ] **3. A वाले 11 skills लगाओ।**

  Windows: `powershell -ExecutionPolicy Bypass -File .\setup-skills.ps1`

  Mac / Linux: `bash setup-skills.sh`

  जाँच: आख़िरी line `Done:` से शुरू होती है।
- [ ] **4. B वाले 3 skills लगाओ।** `<project>` की जगह उस machine पर project का पूरा path दो।

  Windows: `powershell -ExecutionPolicy Bypass -File .\setup-skills.ps1 -Project "<project>"`

  Mac / Linux: `bash setup-skills.sh --project "<project>"`

  जाँच: `Done:` दिखे, और project में `git status` इन 3 folders को न दिखाए।
- [ ] **5. Claude Code का नया session** project में खोलो और पूछो कि कौन से skills मिल रहे हैं।
  जाँच: B के 3 नाम दिखें, और `/handoff`, `/grill-me` और `/thinking-pre-mortem` चलें।
- [ ] **6. हर prompt वाला नियम जोड़ो।** नीचे "हर prompt के लिए नियम" वाला हिस्सा उस machine की `~/.claude/CLAUDE.md` के अंत में जोड़ो। बाकी कुछ मत बदलो। इस repo का `install.ps1` चलाना हो तो पहले उसे चलाओ, क्योंकि वह भी `CLAUDE.md` लगाता है।
  जाँच: नियम file में एक ही बार हो।
- [ ] **7. एक हफ़्ते बाद देखो।** जो skill काम नहीं आया, उसका folder हटा दो।

## A के 11 skills

पहले 5 (काम करने के) की सूची [SETUP.md](SETUP.md) में है। सोचने-जाँचने के 6:

| Skill | कब काम आएगा | ध्यान दो |
|---|---|---|
| [think-evidence-vs-inference-sort](https://github.com/product-on-purpose/thinking-framework-skills/tree/b3d13f735f1632c70ca43863cc4c15c4538a3d28/skills/think-evidence-vs-inference-sort) | किसी जवाब पर भरोसा करने से पहले | बताता है कि बात सबूत है या अंदाज़ा; सच है या नहीं, यह नहीं |
| [think-draft-blind-verification](https://github.com/product-on-purpose/thinking-framework-skills/tree/b3d13f735f1632c70ca43863cc4c15c4538a3d28/skills/think-draft-blind-verification) | याद से लिखे नाम, तारीख़ और आँकड़े जाँचने हों | सिर्फ़ तब, जब source न हो। Source हो तो सीधे उसी से मिलाओ। Logic, हिसाब या राय के लिए नहीं |
| [strategy-red-team](https://github.com/phuryn/pm-skills/tree/9af7bfd0bc47fdad43c2eaa7a43cd13918e7aaef/pm-execution/skills/strategy-red-team) | Plan पर हाँ कहने से पहले | "दूसरे model से राय" वाला विकल्प माँगने पर ही; उसमें plan बाहर जाता है |
| [prompt-optimizer](https://github.com/getsentry/skills/tree/6bc9c0e69772c3511c424a063e78f396566927dd/skills/prompt-optimizer) | बार-बार काम आने वाला prompt लिखना या सुधारना हो | एक बार के छोटे prompt के लिए भारी है |
| [thinking-pre-mortem](https://github.com/tjboudreaux/cc-thinking-skills/tree/7b8fece345dfaa11773be7152ccd194589cb5437/skills/thinking-pre-mortem) | बड़ा काम या release शुरू करने से पहले | नाम लेकर बुलाना पड़ता है |
| [thinking-scientific-method](https://github.com/tjboudreaux/cc-thinking-skills/tree/7b8fece345dfaa11773be7152ccd194589cb5437/skills/thinking-scientific-method) | Bug की कई वजहें हो सकती हों | नाम लेकर बुलाना पड़ता है |

ये skills Claude को ज़्यादा समझदार नहीं बनाते, जाँच के steps पक्के करवाते हैं। गहरी research के लिए Claude account का अपना `deep-research` skill है; दूसरा मत लगाओ।

## हर prompt के लिए नियम

Skill हर prompt पर चले, यह पक्का नहीं। इसलिए यह छोटा नियम (करीब 120 tokens):

```markdown
## Thinking rules
- Before answering, state the real question to yourself. If it is ambiguous in a way that changes the answer, ask.
- In answers that matter, separate what was checked (with its source) from what is assumed. Say what was not checked.
- For a costly or hard-to-undo decision, give the strongest case against your own recommendation first.
- Match the depth to the stakes: small questions get short answers.
```

## B के 3 skills

| Skill | कब काम आएगा | ध्यान दो |
|---|---|---|
| [lightweight-charts](https://github.com/tradingview/lightweight-charts/tree/f095ffc36457/.github/skills/lightweight-charts) | Chart का code लिखते या ठीक करते समय | कोई script नहीं |
| [lookahead-audit](https://github.com/aperiodic-io/quant-skills/tree/38c54aa5597a/plugins/quant-foundations/skills/lookahead-audit) | Backtest या feature में भविष्य का data तो नहीं आया | जाँच में आपका feature code चलता है। अपना data `--input` से दो; `--source aperiodic` मत चलाओ, वह बाहर का data source है |
| [order-placement-idempotency](https://github.com/HimanshuJ16/Algo-Trading-Skills/tree/925e831b1fbd/skills/order-placement-idempotency) | Order भेजने वाले code का review, ताकि एक order दो बार न जाए | सिर्फ़ review। असली order वाला code मालिक की साफ़ हाँ के बिना नहीं बदलेगा |

Script इन 3 folders के नाम project की `.git/info/exclude` में जोड़ती है, इसलिए वे commit या रोज़ के auto-push में नहीं जाते। हर skill जाँचे हुए commit से ही आता है, और पहले से मौजूद folder को script नहीं छूती।

## बाद में, ज़रूरत पड़ने पर

ये script में नहीं हैं। लगाने से पहले पूरा पढ़ना और मालिक की हाँ लेना ज़रूरी है।

| Skill | कब |
|---|---|
| [postgres-database-migration](https://github.com/timescale/pg-aiguide/tree/973ba41773a6/skills/postgres-database-migration) | Live database की table बदलनी हो |
| [property-based-testing](https://github.com/trailofbits/skills/tree/c8b882174a4a/plugins/property-based-testing) | पैसों के हिसाब की गहरी testing |
| [differential-review](https://github.com/trailofbits/skills/tree/c8b882174a4a/plugins/differential-review) | Release से पहले security review |
| [backtest-audit](https://github.com/aperiodic-io/quant-skills/tree/38c54aa5597a/plugins/quant-foundations/skills/backtest-audit) | Strategy के नतीजे पर भरोसा करने से पहले |
| [overfitting-control](https://github.com/aperiodic-io/quant-skills/tree/38c54aa5597a/plugins/quant-foundations/skills/overfitting-control) | बहुत सारी strategies में से एक चुननी हो |
| [react-best-practices](https://github.com/vercel-labs/agent-skills/tree/18e8440f8e9e/skills/react-best-practices) | Dashboard धीमा लगे |
| [fastapi](https://github.com/fastapi/fastapi/tree/a2041abbd9a8/fastapi/.agents/skills/fastapi) | नई backend API लिखनी हो |
| [skill-scanner](https://github.com/getsentry/skills/tree/6bc9c0e69772/skills/skill-scanner) | नया skill लगाने से पहले उसकी जाँच |

## मत करो

- इन repos के पूरे plugins मत लगाओ; tokens बढ़ते हैं।
- ऐसा skill मत लगाओ जो असली order भेजे या खुद बाज़ार का data लाए।

## वापस हटाना

- A: `~/.claude/skills` से उस skill का folder हटाओ।
- B: project के `.claude/skills` से उस skill का folder हटाओ।

## Claude से करवाना हो तो

उस machine पर Claude Code में यह लिखो, `<project>` में सही path देकर:

> claude-setup repo की skills-setup/PLAN.md पढ़ो और step 1 से 6 करो। Project का path `<project>` है। हर step की जाँच करके बताओ, और जाँच पास न हो तो रुक जाओ। "बाद में" वाली सूची से कुछ install मत करना।

## क्या परखा गया

- Windows की script और shell script, दोनों Windows PC पर खाली test repo में चलाई गईं।
- असली Mac पर अभी नहीं चलाया। Claude Code के अंदर इन 3 skills को काम करते भी अभी नहीं देखा; वह step 5 में होगा।

## पूरी research

- [9 repos की जाँच](research/skill-repos-review.md)
- [MoneyControl के लिए skills](research/project-skills-shortlist.md)
- [सोचने और जाँचने के skills](research/thinking-skills-shortlist.md)
