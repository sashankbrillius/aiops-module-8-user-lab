# Module 8: Industry Applications & Business Value — Video Script

## Instructor Walkthrough (~20 minutes)

---

### Opening (1 min)

"Welcome to Module 8 — Industry Applications and Business Value. This is our final mega-lab, and it brings everything together into a single business decision.

SmartDine operates across four very different business lines — fine dining, hospital cafeterias, online delivery, and highway food courts. The board wants to expand to five new countries, but first they need proof that their AIOps investment delivers real value.

We're covering four lessons in one lab: industry-specific patterns, vendor selection, ROI measurement, and future trends. Let's start the environment."

```bash
cd module-8-industry-capstone-lab
docker-compose up --build -d
```

"While that builds, let me explain why this matters. 78% of companies using generic AIOps report it doesn't meet their industry needs. That costs $2.5 million per year in wasted investment."

```bash
curl -s http://localhost:7000/health | python3 -m json.tool
```

---

### Part 1: Industry Patterns (5 min)

"Let's start with Lesson 38 — why one-size-fits-all AIOps fails."

```bash
curl -s http://localhost:7000/industries | python3 -m json.tool
```

"Look at these four industries. Finance needs 0.1 millisecond monitoring — that's monitoring every transaction at microsecond granularity. Healthcare needs 60-second vital checks. E-commerce needs traffic spike handling. Telecom needs tower-level network monitoring. You can't use the same tool for all four."

"Let me show you what happens in each:"

```bash
curl -s -X POST http://localhost:7000/industry/finance/monitor \
  -H "Content-Type: application/json" -d '{"num_orders": 100}' | python3 -m json.tool
```

"See the latency in microseconds? Generic AIOps monitors at 1-second intervals — that's 1000 times too slow for trading systems."

```bash
curl -s -X POST http://localhost:7000/industry/healthcare/monitor \
  -H "Content-Type: application/json" -d '{}' | python3 -m json.tool
```

"Healthcare monitors patient vitals and catches sepsis 4 hours before it becomes critical. Generic AIOps only knows if the server CPU is high — completely useless for patient safety."

```bash
curl -s -X POST http://localhost:7000/industry/ecommerce/traffic \
  -H "Content-Type: application/json" -d '{}' | python3 -m json.tool
```

"Right now our delivery platform handles 10x traffic spikes. But for global expansion with Black Friday in 5 countries simultaneously, we need 15x. Let's make that change."

**[MANUAL EDIT 1]**

"Open `main.py`, line 52. Change `traffic_spike_multiplier` from 10 to 15."

```bash
docker-compose up --build -d
curl -s -X POST http://localhost:7000/industry/ecommerce/traffic \
  -H "Content-Type: application/json" -d '{}' | python3 -m json.tool
```

"Now it shows 15x — ready for global expansion."

---

### Part 2: Vendor Selection (4 min)

"Lesson 39 — choosing the right tools. 68% of companies regret their vendor choice within 2 years. Let's not be one of them."

```bash
curl -s http://localhost:7000/vendors/landscape | python3 -m json.tool
```

"8 vendors across 4 categories. Let's score Datadog:"

```bash
curl -s -X POST http://localhost:7000/vendors/evaluate \
  -H "Content-Type: application/json" -d '{"vendor": "Datadog"}' | python3 -m json.tool
```

"Strong in functionality and integration, but cost is a weakness at scale. Now let's see what it actually costs:"

```bash
curl -s -X POST http://localhost:7000/vendors/tco \
  -H "Content-Type: application/json" -d '{"years": 3}' | python3 -m json.tool
```

"Three options: commercial at $1.7M, open-source at $650K, hybrid at $607K. The hybrid approach saves over a million dollars. But the real risk is lock-in:"

```bash
curl -s -X POST http://localhost:7000/vendors/lockin-risk \
  -H "Content-Type: application/json" -d '{"vendor": "Datadog"}' | python3 -m json.tool
```

"72 risk score — $800K to switch, 12 months of migration. The answer? OpenTelemetry — instrument once, switch backends in 30 days."

---

### Part 3: ROI & Business Case (5 min)

"Lesson 40 — this is how you get the board to say yes. First, quantify the pain:"

```bash
curl -s -X POST http://localhost:7000/roi/current-pain \
  -H "Content-Type: application/json" -d '{}' | python3 -m json.tool
```

"Over $23 million per year in preventable losses. Now calculate the ROI:"

```bash
curl -s -X POST http://localhost:7000/roi/calculate \
  -H "Content-Type: application/json" -d '{}' | python3 -m json.tool
```

"340%+ ROI with a 14-month payback at 10% discount rate. But the CFO wants to see it at 8%. Let's make that change."

**[MANUAL EDIT 2]**

"Open `main.py`, line 71. Change `roi_discount_rate` from 0.10 to 0.08."

```bash
docker-compose up --build -d
curl -s -X POST http://localhost:7000/roi/calculate \
  -H "Content-Type: application/json" -d '{}' | python3 -m json.tool
```

"Higher NPV at 8% — future benefits are worth more today. Now build the full business case:"

```bash
curl -s -X POST http://localhost:7000/roi/business-case \
  -H "Content-Type: application/json" -d '{}' | python3 -m json.tool
```

"15-slide structure with CFO Q&A prep. The failed pitch says 'we need better monitoring.' The winning pitch says 'we're losing $23 million per year and this investment pays back in months.'"

---

### Part 4: Future Trends (4 min)

"Lesson 41 — the 10-year roadmap."

```bash
curl -s http://localhost:7000/future/roadmap | python3 -m json.tool
```

"Three waves. Wave 1 is happening now — LLM-powered operations. Wave 2 in 2027 — quantum and agentic AIOps. Wave 3 by 2030 — zero-touch operations."

```bash
curl -s -X POST http://localhost:7000/future/quantum \
  -H "Content-Type: application/json" -d '{"problem": "capacity_planning"}' | python3 -m json.tool
```

"1000x speedup — capacity planning goes from 48 hours to seconds. Not ready today, but practical by 2027."

```bash
curl -s -X POST http://localhost:7000/future/agentic \
  -H "Content-Type: application/json" -d '{"level": "human_on_loop"}' | python3 -m json.tool
```

"Agentic AIOps — the engineer reads incident summaries over coffee instead of getting woken at 2 AM. This is coming in 2025-2028."

---

### Closing (1 min)

"Let's see the combined picture:"

```bash
curl -s http://localhost:7000/roi | python3 -m json.tool
```

"Module 8 proves that AIOps isn't just technology — it's a business investment. Industry-specific patterns prevent $2.5M waste. Vendor-agnostic architecture saves $10M over 5 years. The ROI is 340%+ with a bulletproof business case. And the 10-year roadmap keeps SmartDine ahead of competitors.

The board recommendation: approve global expansion. The AIOps investment proves its value across all four business lines.

In the next module, we'll cover capstone projects. For now, clean up:"

```bash
docker-compose down -v
```

---

## Key Demo Points

1. Run each industry endpoint to show the dramatic differences between monitoring requirements
2. Manual Edit 1: traffic_spike_multiplier 10 → 15 (E-commerce capacity for global expansion)
3. Compare vendor TCO and lock-in risk — Datadog vs Prometheus+Grafana
4. Manual Edit 2: roi_discount_rate 0.10 → 0.08 (stronger NPV for board)
5. Show the agentic AIOps evolution — human-in-loop → human-on-loop → human-off-loop
6. End with combined ROI summary and board recommendation
