# MoneyControl के लिए GitHub skills की shortlist (26 दिसंबर 2026)

> Research का रिकॉर्ड। क्या लगाना है, यह [PLAN.md](../PLAN.md) में है। Private project और PC की अंदरूनी बातें इस copy से हटाई गई हैं।

GitHub पर repo और code search से खोजा, 21 repos की skills की सूची देखी, और नीचे के 15 skills चुने।
सब सिर्फ़ पढ़ा गया: कोई skill या script नहीं चलाई, कुछ install नहीं हुआ।
"हर session" और "चलने पर" अक्षरों में हैं (मोटे तौर पर 4 अक्षर = 1 token)।

## A. पहले ये 3 (कुल करीब 300 tokens हर session)

| # | Skill | Project में कहाँ काम आएगा | License | हर session / चलने पर | ध्यान दो |
|---|---|---|---|---|---|
| 1 | [lightweight-charts](https://github.com/tradingview/lightweight-charts/tree/f095ffc36457/.github/skills/lightweight-charts) (TradingView का अपना) | Frontend यही library v5.2.1 इस्तेमाल करता है; skill v5 का है और installed version की typings से जाँचकर लिखवाता है | Apache-2.0 | 507 / 27,725 | कोई script नहीं |
| 2 | [lookahead-audit](https://github.com/aperiodic-io/quant-skills/tree/38c54aa5597a/plugins/quant-foundations/skills/lookahead-audit) | देखता है कि strategy ने भविष्य का data तो नहीं देख लिया | MIT | 463 / 7,159 | 3 Python scripts; जाँच में आपका feature code import करके चलाता है। Repo नया है (9 stars) |
| 3 | [order-placement-idempotency](https://github.com/HimanshuJ16/Algo-Trading-Skills/tree/925e831b1fbd/skills/order-placement-idempotency) | timeout के बाद एक ही order दो बार न जाए। असली पैसे से पहले की जाँच | Apache-2.0 | 259 / 16,044 | सिर्फ़ review के लिए; order code मालिक की हाँ के बिना नहीं बदलेगा (AGENTS.md) |

## B. ज़रूरत पड़ने पर

| # | Skill | कब | License | हर session / चलने पर | ध्यान दो |
|---|---|---|---|---|---|
| 4 | [postgres-database-migration](https://github.com/timescale/pg-aiguide/tree/973ba41773a6/skills/postgres-database-migration) | Live Postgres की table बदलते समय, ताकि lock या data loss न हो | Apache-2.0 | 1,070 / 23,575 | Description लंबा है, इसलिए हमेशा मत रखो |
| 5 | [property-based-testing](https://github.com/trailofbits/skills/tree/c8b882174a4a/plugins/property-based-testing) | Charges, position size और risk limits के हिसाब की गहरी testing | CC-BY-SA-4.0 | 847 / 3,375 | Python में `hypothesis` package चाहिए, जो अभी project में नहीं है |
| 6 | [differential-review](https://github.com/trailofbits/skills/tree/c8b882174a4a/plugins/differential-review) | Release से पहले security वाला review: login, पैसे का code | CC-BY-SA-4.0 | 479 / 6,772 | `/security-review` से कुछ overlap |
| 7 | [backtest-audit](https://github.com/aperiodic-io/quant-skills/tree/38c54aa5597a/plugins/quant-foundations/skills/backtest-audit) | Strategy के नतीजे पर 12 जाँच, P&L का अलग से हिसाब | MIT | 476 / 10,636 | कुछ जाँच crypto के लिए हैं |
| 8 | [overfitting-control](https://github.com/aperiodic-io/quant-skills/tree/38c54aa5597a/plugins/quant-foundations/skills/overfitting-control) | बहुत सारी strategies में से सबसे अच्छी सच है या संयोग | MIT | 446 / 8,506 | Project में ऐसी जाँच पहले से हो सकती है, पहले मिलाना |
| 9 | [react-best-practices](https://github.com/vercel-labs/agent-skills/tree/18e8440f8e9e/skills/react-best-practices) (Vercel का) | Dashboard धीमा लगे तब | MIT | 329 / 6,811 | कुछ नियम Next.js server के हैं, यहाँ लागू नहीं |
| 10 | [fastapi](https://github.com/fastapi/fastapi/tree/a2041abbd9a8/fastapi/.agents/skills/fastapi) (FastAPI का अपना) | Backend में नई API लिखते समय | MIT | 156 / 4,624 | सबसे हल्का |
| 11 | [skill-scanner](https://github.com/getsentry/skills/tree/6bc9c0e69772/skills/skill-scanner) (Sentry का) | कोई नया skill लगाने से पहले उसकी जाँच | Apache-2.0 | 335 / 9,484 | `uv` से script चलाता है |

## C. सिर्फ़ पढ़ने के लिए

| # | Skill | क्यों काम का | क्यों install नहीं |
|---|---|---|---|
| 12 | [upstox](https://github.com/upstox/upstox-skills/tree/1ae72b1a59e8/skills/upstox) (Upstox का अपना, MIT) | API के v2/v3 का फ़र्क, rate limits, errors, websocket | Agent को **असली order** लगाने का तरीका देता है। |
| 13 | [trade-cost-calculator](https://github.com/krish-vd/claude-quant-skills/tree/0d8c11541abc/skills/trade-cost-calculator) (MIT) | भारत के charges, तारीख के हिसाब से | Project का अपना हिसाब है; दो हिसाब नहीं रखने |
| 14 | [ml4t kill-switch, deflated-sharpe आदि](https://github.com/ml4t/skills/tree/649077d41734) (Apache-2.0) | Trading ML की ग़लतियाँ, ग़लत और सही code साथ-साथ | 61 में से 49 skills अपनी `ml4t` library का ज़िक्र करते हैं, जो project में नहीं है |
| 15 | [quant-research](https://github.com/Jimmy7892/quant-research-skill/tree/5821293a950f/skills/quant-research) (MIT) | Strategy research का ईमानदार तरीका | उदाहरण दूसरे backtest engine के हैं; #2 और #7 से overlap |

## D. इनसे दूर रहो

- **बड़े पैक** (1,000+ skills वाले संग्रह): tokens बढ़ाते हैं और हर skill की जाँच मुमकिन नहीं।
- **"Day trader" और stock tips वाले packs:** यहाँ फ़ैसले आपकी जाँची हुई strategies और risk gate से होते हैं।
- **tradermonty/claude-trading-skills** (11,275 stars): ज़्यादातर skills US market के हैं।
- **agiprolabs/claude-trading-skills:** बड़ा हिस्सा crypto, DeFi और Solana का है।
- **कोई भी skill जो खुद market data लाए:** AGENTS.md के अनुसार हर नए data source की terms पहले पढ़नी होंगी। NSE website से script द्वारा data लेना मना है।

ये राय repo की description और skills के नामों से है, इनकी files पूरी नहीं पढ़ीं।

## E. कहाँ लगाना ठीक रहेगा

- सिर्फ़ इसी project में (`<project>/.claude/skills/`), ताकि बाकी projects में tokens खर्च न हों। यह folder git में दिखेगा, इसलिए feature branch और PR से जाएगा, या local ignore करना होगा।
- Skill के नाम में company का नाम आना यहाँ ठीक है, क्योंकि वे उसी library के लिए हैं।

## F. जाँचा नहीं गया

- हर skill की SKILL.md का शुरुआती हिस्सा और scripts में network/चलने वाले code की खोज देखी; हर line नहीं पढ़ी। Install से पहले चुने हुए skill को पूरा पढ़ूँगा।
- GitHub की code search हर नतीजा नहीं दिखाती, इसलिए कुछ अच्छे skills छूटे हो सकते हैं।
- Antigravity में ये चलते हैं या नहीं, नहीं परखा।
