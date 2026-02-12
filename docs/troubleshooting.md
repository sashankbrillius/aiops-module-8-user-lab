# Module 8: Troubleshooting Guide

## Quick Diagnostic Steps

If any command returns an error, run these checks in order:

### 1. Is Docker running?

```bash
docker info
```

If you see "Cannot connect to the Docker daemon", start Docker first.

### 2. Are the containers running?

```bash
cd module-8-industry-capstone-lab
docker-compose ps
```

You should see 3 services: `industry-capstone-gateway`, `prometheus`, and `grafana`.

- **State should be "Up"** for all 3.
- If any show "Exit" or "Restarting", check the logs (step 3).

### 3. Check gateway logs

```bash
docker-compose logs industry-capstone-gateway
```

Look for:
- `Module 8 gateway: All configs, metrics, and gauges initialized successfully` — means the app started correctly
- Python tracebacks — means there's a code error (see Common Errors below)
- `[ERROR]` lines — gunicorn worker errors

### 4. Test the health endpoint

```bash
curl -v http://localhost:7000/health
```

The `-v` flag shows headers. Look for:
- `HTTP/1.1 200 OK` — gateway is healthy
- `Connection refused` — container isn't running or port isn't mapped
- No response — container is starting or crashed

---

## Common Errors

### "Expecting value: line 1 column 1 (char 0)"

**What it means:** `curl` got an empty response (no JSON). The command `python3 -m json.tool` fails because there's nothing to parse.

**Causes and fixes:**

| Cause | Fix |
|-------|-----|
| Gateway container not running | `docker-compose up --build -d` then wait 30s |
| Gateway crashed on startup | `docker-compose logs industry-capstone-gateway` — look for Python errors |
| Wrong port | Make sure you're using port 7000: `curl http://localhost:7000/health` |
| Container still starting | Wait 30 seconds after `docker-compose up` then retry |
| Route not found (404) | Check endpoint URL spelling carefully |

**Quick fix:** Restart everything:
```bash
docker-compose down
docker-compose up --build -d
sleep 30
curl http://localhost:7000/health
```

### "Connection refused" or "Failed to connect"

**What it means:** Nothing is listening on port 7000.

**Fixes:**
1. Check if containers are running: `docker-compose ps`
2. Restart: `docker-compose up --build -d`
3. Check if another service uses port 7000: `lsof -i :7000`
4. Check Docker port mapping: `docker port module-8-industry-capstone-industry-capstone-gateway-1`

### "port is already allocated"

**What it means:** Ports 7000, 9090, or 3000 are already in use by another lab or service.

**Fix:** Stop the conflicting service:
```bash
docker-compose -f ../module-7-security-governance-lab/docker-compose.yml down
docker-compose -f ../lesson-38-industry-aiops-lab/docker-compose.yml down
docker-compose up --build -d
```

Or find and stop whatever is using the port:
```bash
lsof -i :7000
kill <PID>
```

### "no such image" or build failures

**What it means:** Docker can't build the gateway image.

**Fixes:**
1. Make sure you're in the right directory: `cd module-8-industry-capstone-lab`
2. Rebuild without cache: `docker-compose build --no-cache`
3. Check disk space: `docker system df`
4. Clean up old images: `docker system prune -f`

### Container keeps restarting

**What it means:** The app crashes shortly after starting.

**Debug steps:**
```bash
docker-compose logs --tail 50 industry-capstone-gateway
```

Common causes:
- **ImportError:** Missing Python package — check `requirements.txt` has `flask`, `gunicorn`, `prometheus-client`
- **SyntaxError:** Code edit introduced a typo — check the file you edited
- **IndentationError:** Spaces vs tabs mismatch after manual edit

### Manual edit broke the gateway

If the gateway stopped working after a manual edit:

1. Check what you changed:
   ```bash
   docker-compose logs --tail 20 industry-capstone-gateway
   ```

2. Common mistakes:
   - **Edit 1 (line 52):** Only change the number `10` to `15`. Don't change the key name or remove the comma.
   - **Edit 2 (line 71):** Only change `0.10` to `0.08`. Keep the comma at the end.

3. Verify your edit looks exactly like this:

   **Line 52 (after edit):**
   ```python
       "traffic_spike_multiplier": 15,
   ```

   **Line 71 (after edit):**
   ```python
       "roi_discount_rate": 0.08,
   ```

4. Rebuild after fixing:
   ```bash
   docker-compose up --build -d
   ```

---

## Grafana Issues

### Dashboard shows "No Data"

**Causes:**
1. Prometheus can't reach the gateway — check: `curl http://localhost:9090/targets`
2. No API calls made yet — run some curl commands first, then check Grafana
3. Dashboard not loaded — go to Grafana → Dashboards → Browse → "Module 8"

### Can't log into Grafana

Default credentials: **admin / admin**. Skip the password change prompt.

### Prometheus targets show "DOWN"

```bash
curl http://localhost:9090/api/v1/targets | python3 -m json.tool
```

If the gateway target is DOWN:
- The gateway container might still be starting
- Check: `docker-compose logs industry-capstone-gateway`

---

## Smoke Test

Run the included smoke test to validate all endpoints:

```bash
chmod +x smoke_test.sh
./smoke_test.sh
```

This tests all 25+ endpoints and reports pass/fail with response details.

---

## Full Reset

If nothing works, do a complete reset:

```bash
docker-compose down -v --remove-orphans
docker system prune -f
docker-compose up --build -d
sleep 30
curl http://localhost:7000/health
```

---

## Getting Help

If you're still stuck:
1. Run: `docker-compose logs > /tmp/module8-logs.txt 2>&1`
2. Run: `docker-compose ps > /tmp/module8-status.txt 2>&1`
3. Share both files for debugging
