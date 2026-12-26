# दूसरे system पर skills का setup (कम से कम tokens)

Default में 11 हल्के skills लगते हैं: 5 काम करने के और 6 सोचने-जाँचने के। Plugin, hook या settings में कोई बदलाव नहीं होता।
हर skill उसी commit से आता है जो जाँचा गया था। पहले से मौजूद skill को script छूती नहीं है।

पूरा क्रम और MoneyControl के 3 skills: [PLAN.md](PLAN.md)

## Steps

1. दूसरे system पर Git और Claude Code होने चाहिए। वहाँ यह repo लाओ:

   ```
   git clone https://github.com/RVarlekar/claude-setup.git
   ```
2. `claude-setup/skills-setup` folder में terminal खोलकर चलाओ।

   Windows:

   ```powershell
   powershell -ExecutionPolicy Bypass -File .\setup-skills.ps1
   ```

   Mac / Linux:

   ```bash
   bash setup-skills.sh
   ```

3. Claude Code का नया session खोलो और `/handoff` या `/grill-me` लिखकर देखो कि वे दिखते हैं।

## Token का हिसाब

"हर session" = description, जो हमेशा context में रहता है। "चलने पर" = पूरी SKILL.md, सिर्फ़ इस्तेमाल के समय। गिनती अक्षरों में है।

| Skill | काम | हर session | चलने पर |
|---|---|---|---|
| verification-before-completion | "Done" से पहले ताज़ा test का सबूत | 225 | 3,315 |
| receiving-code-review | Review की बात मानने से पहले जाँच | 234 | 5,882 |
| grilling | Plan पर सवाल | 152 | 1,721 |
| grill-me | `/grill-me` से grilling चलाना | 0 | 39 |
| handoff | `/handoff` से दूसरे agent को काम सौंपना | 0 | 927 |
| think-evidence-vs-inference-sort | सबूत, अंदाज़ा और मान्यता अलग करना | 354 | 4,486 |
| think-draft-blind-verification | याद से लिखे तथ्यों की जाँच, ऐसे agent से जिसने जवाब नहीं देखा | 552 | 19,225 |
| strategy-red-team | Plan की सबसे कमज़ोर मान्यता पर हमला | 385 | 4,055 |
| prompt-optimizer | Prompt की जाँच और सुधार | 332 | 4,237 |
| thinking-pre-mortem | `/thinking-pre-mortem`: मान लो plan फ़ेल हुआ, क्यों? | 0 | 3,453 |
| thinking-scientific-method | `/thinking-scientific-method`: असली वजह परखकर ढूँढना | 0 | 4,014 |
| **Default कुल** | | **2,234** (मोटे तौर पर 560 tokens) | |
| writing-for-agents (extra) | AGENTS.md / CLAUDE.md साफ़ रखना | 103 | 10,733 |
| ui-ux-pro-max (extra) | UI और chart की सलाह | 497 | 18,137 |
| archify (extra) | Diagrams | 590 | 23,740 |

## भारी skills, सिर्फ़ ज़रूरत हो तो

`archify` को Node.js 18+ और `ui-ux-pro-max` को Python 3 चाहिए। जो चाहिए, सिर्फ़ उसका नाम दो:

```powershell
powershell -ExecutionPolicy Bypass -File .\setup-skills.ps1 -Extra archify
```

```bash
bash setup-skills.sh archify
```

एक से ज़्यादा: Windows में `-Extra archify,ui-ux-pro-max`, Mac में `archify ui-ux-pro-max`।

`ui-ux-pro-max` को सिर्फ़ UI वाले project में लगाना सस्ता है, ताकि बाकी projects में उसका खर्च न आए। Windows में `-Target <project>\.claude\skills`, Mac में आगे `SKILLS_TARGET=<project>/.claude/skills`। ध्यान रहे, 11 default skills भी उसी folder में जाएँगे।

## Tokens बचाने के लिए

- इन repos के पूरे plugins मत लगाओ। superpowers और ponytail के plugin हर session में अपने नियम context में जोड़ते हैं।
- इस्तेमाल न होने वाला skill हटा दो: `.claude/skills` से उसका folder delete करना काफ़ी है।

## Antigravity के लिए (चाहो तो)

Target `~/.agents/skills` दो। यह जगह ui-ux-pro-max की README से ली है; Antigravity में चलाकर नहीं परखी।
