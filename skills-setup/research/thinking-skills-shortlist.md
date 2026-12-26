# Critical thinking, जवाबों की जाँच और गहरी research के skills (26 दिसंबर 2026)

> Research का रिकॉर्ड। क्या लगाना है, यह [PLAN.md](../PLAN.md) में है। Private project और PC की अंदरूनी बातें इस copy से हटाई गई हैं।

सिर्फ़ पढ़ा गया। कोई skill या script नहीं चलाई, कुछ install नहीं हुआ।
"हर session" और "चलने पर" अक्षरों में हैं (मोटे तौर पर 4 अक्षर = 1 token)।

## पहले एक सच

Skill से model ज़्यादा समझदार नहीं बनता; वह उससे जाँच के steps पक्के तौर पर करवाता है।
इस विषय के सबसे ज़्यादा stars वाले repo (cc-thinking-skills, 1,836 stars) ने अपने skills खुद नापे। उसकी [audit](https://github.com/tjboudreaux/cc-thinking-skills/blob/7b8fece345dfaa11773be7152ccd194589cb5437/analysis/AUDIT.md) में सबसे अच्छा नतीजा +4 percentage point है, वह भी कच्चा, और वह खुद "proven" कहने से मना करता है।
इसलिए 28 या 70 skills वाला पूरा pack लगाने से फ़ायदा साबित नहीं है, खर्च पक्का है।

## A. ये 6 लगाने लायक (कुल 1,623 अक्षर, करीब 400 tokens हर session)

| # | Skill | आपकी कौन सी ज़रूरत | License | हर session / चलने पर |
|---|---|---|---|---|
| 1 | [think-draft-blind-verification](https://github.com/product-on-purpose/thinking-framework-skills/tree/b3d13f735f1632c70ca43863cc4c15c4538a3d28/skills/think-draft-blind-verification) | जवाबों का review: हर दावे पर सवाल बनाता है और ऐसे agent से पूछता है जिसने जवाब देखा ही नहीं | Apache-2.0 | 552 / 19,225 |
| 2 | [think-evidence-vs-inference-sort](https://github.com/product-on-purpose/thinking-framework-skills/tree/b3d13f735f1632c70ca43863cc4c15c4538a3d28/skills/think-evidence-vs-inference-sort) | हर बात को सबूत, अंदाज़ा और मान्यता में बाँटता है | Apache-2.0 | 354 / 4,486 |
| 3 | [strategy-red-team](https://github.com/phuryn/pm-skills/tree/9af7bfd0bc47fdad43c2eaa7a43cd13918e7aaef/pm-execution/skills/strategy-red-team) | Plan की सबसे कमज़ोर मान्यता पर हमला, सबसे सस्ती जाँच और रुकने की शर्त | MIT | 385 / 4,055 |
| 4 | [prompt-optimizer](https://github.com/getsentry/skills/tree/6bc9c0e69772/skills/prompt-optimizer) (Sentry का) | Prompt की जाँच और सुधार, टेस्ट के साथ | Apache-2.0 | 332 / 4,237 |
| 5 | [thinking-pre-mortem](https://github.com/tjboudreaux/cc-thinking-skills/tree/7b8fece345dfaa11773be7152ccd194589cb5437/skills/thinking-pre-mortem) | "मान लो plan फ़ेल हो गया, क्यों?" | MIT | 0 / 3,453 |
| 6 | [thinking-scientific-method](https://github.com/tjboudreaux/cc-thinking-skills/tree/7b8fece345dfaa11773be7152ccd194589cb5437/skills/thinking-scientific-method) | Bug या समस्या की असली वजह परखकर ढूँढना | MIT | 0 / 4,014 |

5 और 6 तभी चलते हैं जब आप नाम लेकर बुलाएँ, इसलिए उनका हर session का खर्च शून्य है।
इन 6 में से किसी के folder में चलने वाली script नहीं मिली।

## B. जो पहले से है

- **deep-research:** आपके Claude account में पहले से है। दूसरा research skill लगाने से दोनों टकराएँगे।
- **grilling / grill-me, receiving-code-review, verification-before-completion:** पहले वाले PLAN.md में हैं।
- **/code-review और /security-review:** Claude Code में पहले से हैं।

## C. चाहो तो, किसी एक ज़रूरत के लिए

| # | Skill | कब | ध्यान दो |
|---|---|---|---|
| 7 | [critical-thinking](https://github.com/Johna2an/critical-thinking/tree/8bc32ac7f7a80728e68bc1242fbba187dff0e50f/skill) (MIT) | एक ही skill में सब चाहिए; 51 किताबों पर आधारित | 1,975 अक्षर हर session, यानी A के सभी 6 से ज़्यादा; लगभग हर सवाल पर चल पड़ेगा। सिर्फ़ 11 stars |
| 8 | [critical-thinking](https://github.com/tronghieu/agent-skills/tree/eda8654d2d313680d9ea4b27e595f7d49b0f749b/skills/critical-thinking) (MIT) | Document के तर्क की जाँच, quote के साथ | पहले आपकी राय पूछता है और आपकी सोच का profile file में रखता है |
| 9 | [fact-check](https://github.com/petar-nauka/fact-check-skill/tree/ebfde09a28b5547cbed29f5f66ddfd3595e64ade) (MIT) | ख़बर, link या screenshot सच है या नहीं | ज़्यादा ध्यान ख़बरों और अफ़वाहों पर |
| 10 | [second-opinion](https://github.com/trailofbits/skills/tree/c8b882174a4a/plugins/second-opinion/skills/second-opinion) (CC-BY-SA-4.0) | Antigravity या Codex से code की दूसरी राय | आपका code दूसरी company के model को जाता है |

## D. मत लगाओ

| # | Repo | क्यों |
|---|---|---|
| 11 | [llm-council](https://github.com/aiwithremy/claude-skills-llm-council) (3,754 stars) | License नहीं है। 5 सलाहकार और फिर उनका review, इसलिए हर सवाल कई गुना महँगा; सलाहकार वही एक model हैं |
| 12 | [ExpertLens](https://github.com/Ashutosh2M/ExpertLens) | "Expert सोच" का वादा, पर 30,000+ अक्षर पढ़वाता है, और कोई नापा हुआ नतीजा नहीं दिखा |
| 13 | [claude-deep-research-skill](https://github.com/199-biotechnologies/claude-deep-research-skill) (1,245 stars) | आपके मौजूदा deep-research से नाम और काम दोनों में टकराव |
| 14 | [prompt-improver](https://github.com/ndpvt-web/prompt-improver) | हर prompt को एक ही "Aristotelian" ढाँचे में ढालता है; #4 बेहतर |
| 15 | cc-thinking-skills (28) या thinking-framework-skills (70) का पूरा pack | दूसरे pack की descriptions ही 35,060 अक्षर हैं, करीब 8,800 tokens हर session |

## E. "हर prompt" के लिए skill नहीं, नियम

Skill तभी चलता है जब Claude को वह काम का लगे, इसलिए हर prompt पर उसका चलना पक्का नहीं। हर prompt के लिए CLAUDE.md में छोटा नियम ज़्यादा भरोसेमंद और सस्ता है:

```
- Before answering, state the real question. If it is ambiguous in a way that changes the answer, ask.
- In answers that matter, separate what was checked (with source) from what is assumed. Say what was not checked.
- For a costly or hard-to-undo decision, give the strongest case against your own recommendation first.
- Match the depth to the stakes: small questions get short answers.
```

करीब 100 tokens। आख़िरी line ज़रूरी है, वरना छोटे सवाल भी लंबे और महँगे हो जाएँगे।

## F. जाँचा नहीं गया

- किसी skill को चलाकर उसका असर नहीं नापा।
- SKILL.md के मुख्य हिस्से पढ़े, हर reference file नहीं। Setup में डालने से पहले A वाले 6 पूरे पढ़ने हैं।
- GitHub की search सब कुछ नहीं दिखाती, इसलिए कुछ skills छूटे हो सकते हैं।
