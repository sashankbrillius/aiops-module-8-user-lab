# Module 8: Industry Applications & Business Value — Mega-Lab

## Scenario: SmartDine Global Expansion Decision

SmartDine operates across **4 business lines**: financial-district fine dining, hospital cafeterias, online food delivery, and highway food courts. The board wants to expand to **5 new countries** (UK, Germany, Japan, Australia, Brazil) but must first prove their AIOps investment delivers real business value.

Your mission: evaluate industry-specific patterns, select the right vendors, measure ROI, and build a future-proof technology roadmap — all to support the $47M expansion decision.

**Duration:** 30–45 minutes
**Mode:** Mock (no API keys or external services needed)

---

## Setup

### Step 1: Start the Lab

```bash
cd module-8-industry-capstone-lab
docker-compose up --build -d
```

Wait ~30 seconds for all services to start.

### Step 2: Verify Services

```bash
curl http://localhost:7000/health
```

**Expected output:**
```json
{
  "status": "healthy",
  "service": "SmartDine Industry Applications Gateway",
  "module": 8,
  "mode": "mock"
}
```

### Step 3: Review the Scenario

```bash
curl -s http://localhost:7000/overview | python3 -m json.tool
```

This shows all 4 lessons, the SmartDine context, and current configuration values. Note the `ECOMMERCE_CONFIG` and `ROI_CONFIG` values — you'll change these later.

### Access Points

| Service | URL | Credentials |
|---------|-----|-------------|
| Gateway API | http://localhost:7000 | — |
| Prometheus | http://localhost:9090 | — |
| Grafana | http://localhost:3000 | admin / admin |

---

## Part 1: Industry-Specific AIOps Patterns (Lesson 38)

### Learning Objective
Understand why one-size-fits-all AIOps fails and how to implement industry-specific monitoring patterns for Finance, Healthcare, E-commerce, and Telecom.

### 1.1 — Explore All 4 Industries

```bash
curl -s http://localhost:7000/industries | python3 -m json.tool
```

**What to look for:**
- Each industry has completely different monitoring requirements
- Finance needs 0.1ms granularity; Healthcare needs 60s vital checks
- The `traffic_spike_multiplier` for E-commerce is currently **10** — you'll change this later
- Generic AIOps wastes $2.5M/year because it ignores industry differences

### 1.2 — Compare Industry Approaches

```bash
curl -s -X POST http://localhost:7000/industries/compare \
  -H "Content-Type: application/json" \
  -d '{}' | python3 -m json.tool
```

**What this shows:** Side-by-side comparison of priorities, granularity, failure modes, and compliance requirements. Notice how Finance cares about sub-millisecond latency while Healthcare cares about patient safety — completely different monitoring needs.

### 1.3 — Finance: Trading System Monitoring

```bash
curl -s -X POST http://localhost:7000/industry/finance/monitor \
  -H "Content-Type: application/json" \
  -d '{"num_orders": 100}' | python3 -m json.tool
```

**What to observe:**
- Latency metrics in **microseconds** (not seconds!)
- Fill rate, slippage, and reject rate
- SEC/FINRA compliance status
- Generic AIOps monitors at 1-second granularity — 1000x too slow

### 1.4 — Finance: Fraud Detection

```bash
curl -s -X POST http://localhost:7000/industry/finance/fraud \
  -H "Content-Type: application/json" \
  -d '{}' | python3 -m json.tool
```

**What to observe:** 99.4% fraud detection accuracy, real-time transaction scanning, amount blocked.

### 1.5 — Healthcare: Patient Safety Monitoring

```bash
curl -s -X POST http://localhost:7000/industry/healthcare/monitor \
  -H "Content-Type: application/json" \
  -d '{}' | python3 -m json.tool
```

**What to observe:**
- Vital checks every 60 seconds
- Sepsis early detection (93% accuracy, 4-hour lead time)
- Allergen alerts and dietary compliance
- HIPAA encryption and audit logging
- Generic AIOps only monitors CPU — completely misses patient safety signals

### 1.6 — Healthcare: HIPAA Compliance

```bash
curl -s -X POST http://localhost:7000/industry/healthcare/compliance \
  -H "Content-Type: application/json" \
  -d '{}' | python3 -m json.tool
```

### 1.7 — E-commerce: Traffic Spike Handling

```bash
curl -s -X POST http://localhost:7000/industry/ecommerce/traffic \
  -H "Content-Type: application/json" \
  -d '{}' | python3 -m json.tool
```

**What to observe:**
- Current `traffic_spike_multiplier` is **10x** — handles 10x normal traffic
- Predictive auto-scaling 15 minutes ahead
- Generic AIOps crashes during Black Friday; E-commerce AIOps pre-scales

### 1.8 — E-commerce: Checkout Funnel Analysis

```bash
curl -s -X POST http://localhost:7000/industry/ecommerce/checkout \
  -H "Content-Type: application/json" \
  -d '{}' | python3 -m json.tool
```

**What to observe:** Full funnel from visitors → product views → cart → checkout → payment → order. Every 100ms of latency costs 1% conversion rate.

### 1.9 — Telecom: Network Monitoring

```bash
curl -s -X POST http://localhost:7000/industry/telecom/network \
  -H "Content-Type: application/json" \
  -d '{}' | python3 -m json.tool
```

**What to observe:** 50,000 towers monitored, outage prediction with 93% accuracy, 2-hour lead time.

### 1.10 — Telecom: Churn Prediction

```bash
curl -s -X POST http://localhost:7000/industry/telecom/churn \
  -H "Content-Type: application/json" \
  -d '{}' | python3 -m json.tool
```

**What to observe:** 60-day advance churn prediction, risk signals, revenue saved through proactive intervention.

---

## ✏️ Manual Edit 1: Increase Traffic Spike Capacity

SmartDine's online delivery platform needs to handle bigger traffic spikes for global expansion (Black Friday in 5 countries simultaneously).

### What to Change

**File:** `app/services/industry-capstone-gateway/src/main.py`
**Line:** 52

**Before:**
```python
    "traffic_spike_multiplier": 10,
```

**After:**
```python
    "traffic_spike_multiplier": 15,
```

### Apply the Change

```bash
docker-compose up --build -d
```

### Verify the Change

```bash
curl -s -X POST http://localhost:7000/industry/ecommerce/traffic \
  -H "Content-Type: application/json" \
  -d '{}' | python3 -m json.tool
```

**Expected:** The `traffic_spike_multiplier` should now show **15** instead of 10. The system handles 15x normal traffic — sufficient for simultaneous Black Friday events across 5 countries.

---

## Part 2: Vendor Ecosystem & Tool Selection (Lesson 39)

### Learning Objective
Learn how to evaluate AIOps vendors, calculate total cost of ownership (TCO), assess lock-in risk, and design a vendor-agnostic architecture.

### 2.1 — Survey the Vendor Landscape

```bash
curl -s http://localhost:7000/vendors/landscape | python3 -m json.tool
```

**What to observe:**
- 4 categories: Commercial, Open-Source, Cloud-Native, Specialized
- 73% of enterprises use 3+ monitoring vendors
- 68% regret their vendor choice within 2 years
- Average vendor migration costs $5M over 12–18 months

### 2.2 — Evaluate a Vendor (50-Criteria Scorecard)

```bash
curl -s -X POST http://localhost:7000/vendors/evaluate \
  -H "Content-Type: application/json" \
  -d '{"vendor": "Datadog"}' | python3 -m json.tool
```

Try different vendors:
```bash
curl -s -X POST http://localhost:7000/vendors/evaluate \
  -H "Content-Type: application/json" \
  -d '{"vendor": "Prometheus + Grafana"}' | python3 -m json.tool
```

**What to observe:** Weighted scoring (functionality 40%, cost 25%, scalability 15%, integration 10%, support 5%, vendor health 5%). Different vendors excel at different things.

### 2.3 — Calculate 3-Year TCO

```bash
curl -s -X POST http://localhost:7000/vendors/tco \
  -H "Content-Type: application/json" \
  -d '{"years": 3}' | python3 -m json.tool
```

**What to observe:**
- 3 options compared: Full Commercial, Full Open-Source, Hybrid
- Hidden costs are 2.5–3x the advertised license price
- The Hybrid approach saves significantly over pure commercial

### 2.4 — Assess Vendor Lock-in Risk

```bash
curl -s -X POST http://localhost:7000/vendors/lockin-risk \
  -H "Content-Type: application/json" \
  -d '{"vendor": "Datadog"}' | python3 -m json.tool
```

Compare with open-source:
```bash
curl -s -X POST http://localhost:7000/vendors/lockin-risk \
  -H "Content-Type: application/json" \
  -d '{"vendor": "Prometheus + Grafana"}' | python3 -m json.tool
```

**What to observe:** Datadog has ~72 risk score ($800K to switch, 12 months). Prometheus+Grafana has ~15 risk score ($50K, 2 months). OpenTelemetry is the key to keeping options open.

### 2.5 — Get Vendor Strategy Recommendation

```bash
curl -s -X POST http://localhost:7000/vendors/recommend \
  -H "Content-Type: application/json" \
  -d '{}' | python3 -m json.tool
```

**What to observe:** Hybrid approach — start commercial for speed, instrument with OpenTelemetry, migrate to open-source when ready. Saves $10.3M over 5 years.

---

## Part 3: ROI Measurement & Business Value (Lesson 40)

### Learning Objective
Learn to calculate AIOps ROI, quantify current-state pain, build executive business cases, and translate technical metrics into business language.

### 3.1 — Quantify Current-State Pain

```bash
curl -s -X POST http://localhost:7000/roi/current-pain \
  -H "Content-Type: application/json" \
  -d '{}' | python3 -m json.tool
```

**What to observe:**
- Total annual pain: ~$23M+ from incidents, churn, engineering waste, compliance risk
- Only 30% of services are monitored — 70% of revenue runs blind
- "Doing nothing" is the most expensive option

### 3.2 — Calculate Full ROI

```bash
curl -s -X POST http://localhost:7000/roi/calculate \
  -H "Content-Type: application/json" \
  -d '{}' | python3 -m json.tool
```

**What to observe:**
- ROI percentage, NPV, payback period
- Current discount rate is **10%** — you'll change this to 8% later
- Benefits: incident reduction, faster resolution, automation, coverage, retention

### 3.3 — Build Executive Business Case

```bash
curl -s -X POST http://localhost:7000/roi/business-case \
  -H "Content-Type: application/json" \
  -d '{}' | python3 -m json.tool
```

**What to observe:** 15-slide structure, CFO Q&A preparation, common mistakes to avoid. This is how engineering teams get board approval.

### 3.4 — Executive Dashboard

```bash
curl -s -X POST http://localhost:7000/roi/executive-dashboard \
  -H "Content-Type: application/json" \
  -d '{}' | python3 -m json.tool
```

**What to observe:** Revenue protection, MTTR reduction, incidents prevented — all in business language, not technical jargon.

### 3.5 — Sensitivity Analysis

```bash
curl -s http://localhost:7000/roi/sensitivity | python3 -m json.tool
```

**What to observe:** Even the pessimistic scenario (50% benefits, 20% cost overrun) shows positive ROI. This makes the business case bulletproof.

---

## ✏️ Manual Edit 2: Lower Discount Rate for Stronger Business Case

The CFO wants to see the NPV at a lower discount rate (8% instead of 10%) to reflect current market conditions. A lower discount rate means future benefits are worth more today — making the business case stronger.

### What to Change

**File:** `app/services/industry-capstone-gateway/src/main.py`
**Line:** 71

**Before:**
```python
    "roi_discount_rate": 0.10,
```

**After:**
```python
    "roi_discount_rate": 0.08,
```

### Apply the Change

```bash
docker-compose up --build -d
```

### Verify the Change

```bash
curl -s -X POST http://localhost:7000/roi/calculate \
  -H "Content-Type: application/json" \
  -d '{}' | python3 -m json.tool
```

**Expected:** The discount rate should now show **8%** instead of 10%. The NPV should be higher because future benefits are discounted less. This strengthens the business case for the board.

---

## Part 4: Future Trends & Emerging Technologies (Lesson 41)

### Learning Objective
Understand the 10-year AIOps technology roadmap — quantum computing, neuromorphic edge computing, agentic AIOps, and how to prepare your organization.

### 4.1 — 10-Year Technology Roadmap

```bash
curl -s http://localhost:7000/future/roadmap | python3 -m json.tool
```

**What to observe:** Three waves:
- **Wave 1 (2025–2027):** LLM-powered analysis, predictive auto-scaling — happening now
- **Wave 2 (2027–2030):** Agentic AIOps, quantum optimization — coming soon
- **Wave 3 (2030–2035):** Self-healing infrastructure, zero-human-touch — future

### 4.2 — Quantum Computing Simulation

```bash
curl -s -X POST http://localhost:7000/future/quantum \
  -H "Content-Type: application/json" \
  -d '{"problem": "capacity_planning"}' | python3 -m json.tool
```

Try other problems:
```bash
curl -s -X POST http://localhost:7000/future/quantum \
  -H "Content-Type: application/json" \
  -d '{"problem": "supply_chain"}' | python3 -m json.tool
```

**What to observe:** 1000x speedup for capacity planning — 48 hours classical → seconds quantum. Not production-ready today, but practical by 2027–2028.

### 4.3 — Neuromorphic Edge Computing

```bash
curl -s -X POST http://localhost:7000/future/neuromorphic \
  -H "Content-Type: application/json" \
  -d '{"location": "highway_food_court", "sensors": 50}' | python3 -m json.tool
```

Try other locations:
```bash
curl -s -X POST http://localhost:7000/future/neuromorphic \
  -H "Content-Type: application/json" \
  -d '{"location": "hospital_cafeteria"}' | python3 -m json.tool
```

**What to observe:** 1000x energy efficiency, sub-millisecond latency, battery life from hours to months. Perfect for SmartDine's IoT sensor networks.

### 4.4 — Agentic AIOps Evolution

```bash
curl -s -X POST http://localhost:7000/future/agentic \
  -H "Content-Type: application/json" \
  -d '{"level": "human_in_loop"}' | python3 -m json.tool
```

Then see the near future:
```bash
curl -s -X POST http://localhost:7000/future/agentic \
  -H "Content-Type: application/json" \
  -d '{"level": "human_on_loop"}' | python3 -m json.tool
```

And the long-term vision:
```bash
curl -s -X POST http://localhost:7000/future/agentic \
  -H "Content-Type: application/json" \
  -d '{"level": "human_off_loop"}' | python3 -m json.tool
```

**What to observe:** Evolution from 25 SREs + 4.5-hour MTTR → 3 SRE architects + sub-minute MTTR. The engineer reads incident summaries over coffee instead of getting paged at 2 AM.

### 4.5 — Technology Maturity Assessment

```bash
curl -s -X POST http://localhost:7000/future/maturity \
  -H "Content-Type: application/json" \
  -d '{}' | python3 -m json.tool
```

Assess a specific technology:
```bash
curl -s -X POST http://localhost:7000/future/maturity \
  -H "Content-Type: application/json" \
  -d '{"technology": "OpenTelemetry"}' | python3 -m json.tool
```

**What to observe:** Overhyped vs underhyped vs correctly valued technologies. SmartDine should invest in underhyped tech (eBPF, OpenTelemetry, causal inference) for best competitive advantage.

---

## Part 5: Combined ROI & Board Recommendation

### 5.1 — Module 8 Combined ROI

```bash
curl -s http://localhost:7000/roi | python3 -m json.tool
```

**What to observe:** Combined value across all 4 lessons — industry patterns, vendor optimization, ROI measurement, and future readiness. This is the complete board-level summary.

---

## Grafana Dashboard

Open **http://localhost:3000** (admin/admin) to see the 16-panel dashboard:

**Row 1 — Industry Patterns (L38):** Industry Requests, Trading Latency, Fraud Accuracy, E-commerce Conversion
**Row 2 — Vendor Selection (L39):** Evaluations Count, TCO Estimate, Lock-in Risk, Vendor Score
**Row 3 — ROI & Business Value (L40):** ROI %, NPV $M, Incidents Prevented, Revenue Protected
**Row 4 — Future Trends (L41):** Quantum Speedup, Neuromorphic Efficiency, Agentic Resolution, Tech Maturity

The dashboard updates in real-time as you run commands. Re-run the commands above and watch the panels change.

---

## Cleanup

```bash
docker-compose down -v
```

---

## Key Takeaways

1. **Industry-specific AIOps** delivers 233% more value than generic approaches
2. **Vendor-agnostic architecture** (OpenTelemetry) saves $10.3M over 5 years
3. **Compelling business cases** translate tech metrics to business language — ROI, not MTTR
4. **Future readiness** requires 90% proven tech + 10% experimental — architecture decisions today enable 1000x improvements tomorrow
5. **SmartDine's board recommendation:** APPROVE global expansion — AIOps investment delivers proven ROI across all 4 business lines
