# 🎯 Quick Reference Card

## One-Command Setup (Recommended)
```bash
bash setup_local.sh
```

## Run Everything Interactively
```bash
bash run_local.sh
```

## Manual 3-Terminal Setup

**Terminal 1: Producer**
```bash
source venv/bin/activate
python -m src.producer.main
```

**Terminal 2: Consumer**
```bash
source venv/bin/activate
python -m src.consumer.main
```

**Terminal 3: Dashboard**
```bash
source venv/bin/activate
streamlit run src/dashboard/app.py
```

Then visit: **http://localhost:8501**

## Docker Control
```bash
# Start services
cd infra && docker compose up -d && cd ..

# Stop services
cd infra && docker compose down && cd ..

# Check status
docker compose -f infra/docker-compose.yml ps

# View logs
docker compose -f infra/docker-compose.yml logs kafka
```

## Virtual Environment
```bash
# Create
python3 -m venv venv

# Activate
source venv/bin/activate  # macOS/Linux
# or
venv\Scripts\activate     # Windows

# Deactivate
deactivate
```

## Configuration
Edit `src/config.py` to change:
- Kafka brokers: `KAFKA_BOOTSTRAP_SERVERS`
- Producer rate: `PRODUCER_MESSAGE_RATE`
- Dashboard refresh: `DASHBOARD_RERUN_INTERVAL`
- History limit: `DASHBOARD_HISTORY_LIMIT`

## Troubleshooting

| Issue | Solution |
|-------|----------|
| Python not found | Install Python 3.9+ or use `python3` |
| Docker not found | Install Docker Desktop |
| ModuleNotFoundError | Activate venv: `source venv/bin/activate` |
| Kafka connection failed | Wait 10s or restart: `cd infra && docker compose restart kafka && cd ..` |
| Port already in use | Change port in `src/config.py` or kill process |

## Full Documentation
- 📖 [GETTING_STARTED.md](GETTING_STARTED.md) - Complete setup guide
- 📁 [STRUCTURE.md](STRUCTURE.md) - Project architecture
- 🛠️ [COMMANDS.md](COMMANDS.md) - All commands
- ✅ [LOCAL_EXECUTION_READINESS.md](LOCAL_EXECUTION_READINESS.md) - Verification checklist

---
**Print this page for quick reference!**
