# Module 8: Industry Applications & Business Value — Mega-Lab

## SmartDine Global Expansion Decision

One unified hands-on lab covering **Lessons 38–41** in a single SmartDine scenario.

| Lesson | Topic | What You'll Learn |
|--------|-------|-------------------|
| 38 | Industry-Specific AIOps | Why generic AIOps fails — Finance, Healthcare, E-commerce, Telecom patterns |
| 39 | Vendor Ecosystem & Tool Selection | Evaluate vendors, calculate TCO, avoid $5M lock-in |
| 40 | ROI Measurement & Business Value | Calculate ROI, build executive business cases, translate tech → business |
| 41 | Future Trends & Emerging Tech | Quantum computing, neuromorphic edge, agentic AIOps, 10-year roadmap |

## Quick Start

```bash
docker-compose up --build -d
```

Wait ~30 seconds, then verify:

```bash
curl http://localhost:7000/health
curl http://localhost:7000/overview
```

## Access Points

| Service | URL |
|---------|-----|
| Gateway API | http://localhost:7000 |
| Prometheus | http://localhost:9090 |
| Grafana | http://localhost:3000 (admin/admin) |

## Lab Guide

See **[docs/instructions.md](docs/instructions.md)** for the complete step-by-step walkthrough.

## Manual Edits (Hands-On)

1. **Lesson 38:** Change `traffic_spike_multiplier` from `10` to `15` in `ECOMMERCE_CONFIG` (line 52)
2. **Lesson 40:** Change `roi_discount_rate` from `0.10` to `0.08` in `ROI_CONFIG` (line 71)

## Mode

All responses are **mock/simulated** — no API keys, GPUs, or external services needed.

## Cleanup

```bash
docker-compose down -v
```
