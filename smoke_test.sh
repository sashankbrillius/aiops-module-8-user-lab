#!/usr/bin/env bash
set -euo pipefail

BASE="http://localhost:7000"
PASS=0
FAIL=0

check() {
  local label="$1" url="$2" method="${3:-GET}" body="${4:-}"
  local tmpfile
  tmpfile=$(mktemp)
  if [ "$method" = "POST" ]; then
    status=$(curl -s -o "$tmpfile" -w "%{http_code}" -X POST -H "Content-Type: application/json" -d "${body:-{}}" "$url")
  else
    status=$(curl -s -o "$tmpfile" -w "%{http_code}" "$url")
  fi
  if [ "$status" = "200" ]; then
    echo "  PASS  $label ($status)"
    PASS=$((PASS + 1))
  else
    echo "  FAIL  $label ($status)"
    echo "        Response: $(head -c 200 "$tmpfile")"
    FAIL=$((FAIL + 1))
  fi
  rm -f "$tmpfile"
}

echo "=== Module 8: Industry Applications Smoke Test ==="
echo ""

echo "--- Checking if gateway is reachable ---"
if ! curl -s -o /dev/null -w "" --connect-timeout 5 "$BASE/health" 2>/dev/null; then
  echo "  ERROR: Gateway not reachable at $BASE"
  echo "  Run: docker-compose up --build -d"
  echo "  Then wait 30 seconds and try again."
  echo "  Check logs: docker-compose logs industry-capstone-gateway"
  exit 1
fi

echo "--- Core ---"
check "Health"               "$BASE/health"
check "Metrics"              "$BASE/metrics"
check "Overview"             "$BASE/overview"

echo "--- Lesson 38: Industry Patterns ---"
check "Industries List"      "$BASE/industries"
check "Industries Compare"   "$BASE/industries/compare"       POST
check "Finance Monitor"      "$BASE/industry/finance/monitor"  POST
check "Finance Fraud"        "$BASE/industry/finance/fraud"    POST
check "Healthcare Monitor"   "$BASE/industry/healthcare/monitor"   POST
check "Healthcare Compliance" "$BASE/industry/healthcare/compliance" POST
check "E-commerce Traffic"   "$BASE/industry/ecommerce/traffic"    POST
check "E-commerce Checkout"  "$BASE/industry/ecommerce/checkout"   POST
check "Telecom Network"      "$BASE/industry/telecom/network"      POST
check "Telecom Churn"        "$BASE/industry/telecom/churn"        POST

echo "--- Lesson 39: Vendor Selection ---"
check "Vendor Landscape"     "$BASE/vendors/landscape"
check "Vendor Evaluate"      "$BASE/vendors/evaluate"     POST '{"vendor":"Datadog"}'
check "Vendor TCO"           "$BASE/vendors/tco"          POST
check "Vendor Lock-in"       "$BASE/vendors/lockin-risk"  POST '{"vendor":"Datadog"}'
check "Vendor Recommend"     "$BASE/vendors/recommend"    POST

echo "--- Lesson 40: ROI & Business Value ---"
check "ROI Current Pain"     "$BASE/roi/current-pain"     POST
check "ROI Calculate"        "$BASE/roi/calculate"        POST
check "ROI Business Case"    "$BASE/roi/business-case"    POST
check "ROI Exec Dashboard"   "$BASE/roi/executive-dashboard" POST
check "ROI Sensitivity"      "$BASE/roi/sensitivity"
check "ROI Summary"          "$BASE/roi"

echo "--- Lesson 41: Future Trends ---"
check "Future Roadmap"       "$BASE/future/roadmap"
check "Future Quantum"       "$BASE/future/quantum"       POST
check "Future Neuromorphic"  "$BASE/future/neuromorphic"  POST
check "Future Agentic"       "$BASE/future/agentic"       POST
check "Future Maturity"      "$BASE/future/maturity"      POST

echo ""
echo "=== Results: $PASS passed, $FAIL failed ==="
[ "$FAIL" -eq 0 ] && echo "ALL TESTS PASSED" || echo "SOME TESTS FAILED"
exit $FAIL
