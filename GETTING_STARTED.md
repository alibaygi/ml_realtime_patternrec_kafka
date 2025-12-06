# 🚀 Getting Started - Local Setup Guide

Welcome! This guide will help you get the ML Real-Time Pattern Recognition Pipeline running locally in **5 minutes**.

## Prerequisites

Before you start, ensure you have:

- **Python 3.9+** - [Install Python](https://www.python.org/downloads/)
- **Docker Desktop** - [Install Docker](https://www.docker.com/products/docker-desktop)
- **Git** - [Install Git](https://git-scm.com/)
- **Bash shell** (comes with macOS/Linux, Windows users can use WSL or Git Bash)

## Quick Start (5 minutes)

### Option 1: Automated Setup (Recommended)

The easiest way - one command does everything:

```bash
# Clone the repository
git clone https://github.com/yourusername/ml_realtime_patternrec_kafka.git
cd ml_realtime_patternrec_kafka

# Run complete setup
bash setup_local.sh
```

This will:
1. ✅ Check Python and Docker
2. ✅ Create Python virtual environment
3. ✅ Install all dependencies
4. ✅ Start Docker services (Kafka, Zookeeper, etc.)
5. ✅ Generate training data
6. ✅ Train the ML model

**That's it! You're ready to run.**

### Option 2: Quick Setup (For Experienced Users)

If you want more control:

```bash
bash quick_setup.sh
```

This does the same as Option 1 but with less verbose output.

### Option 3: Manual Setup

For those who prefer step-by-step:

```bash
# 1. Create virtual environment
python3 -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

# 2. Install dependencies
pip install -r requirements.txt

# 3. Start Docker services
cd infra
docker compose up -d
cd ..

# 4. Wait for Kafka
sleep 10

# 5. Generate training data and train model
python -m src.model.data_generator
python -m src.model.train
```

## Running the Pipeline

After setup, run the application in **3 separate terminals**:

### Terminal 1: Producer (generates synthetic patterns)
```bash
source venv/bin/activate
python -m src.producer.main
```

Expected output:
```
✅ Connected to Kafka at localhost:9092
🌡️ Starting pattern generation for topic: raw-patterns
📤 Sending 1 message(s) per second
Sent: ID 0, Label: A
Sent: ID 1, Label: B
...
```

### Terminal 2: Consumer (classifies with ML model)
```bash
source venv/bin/activate
python -m src.consumer.main
```

Expected output:
```
✅ Connected to Kafka Consumer (topic: predictions)
✅ Connected to Kafka Producer (topic: predictions)
🧠 Starting ML processing pipeline...
Processed ID 0 | Predicted: A (True: A)
Processed ID 1 | Predicted: B (True: B)
...
```

### Terminal 3: Dashboard (real-time visualization)
```bash
source venv/bin/activate
streamlit run src/dashboard/app.py
```

Expected output:
```
...
You can now view your Streamlit app in your browser.
Local URL: http://localhost:8501
```

**Open your browser to http://localhost:8501** to see the live dashboard!

## Interactive Menu (Alternative)

If you prefer an interactive menu:

```bash
bash run_local.sh
```

Choose from:
1. Run Producer
2. Run Consumer
3. Run Dashboard
4. Run All (requires tmux)
5. Check Status
6. Stop All

## Docker Management

### Check Services Status
```bash
docker compose -f infra/docker-compose.yml ps
```

### View Service Logs
```bash
# Kafka logs
docker compose -f infra/docker-compose.yml logs kafka

# All logs
docker compose -f infra/docker-compose.yml logs
```

### Stop Services
```bash
cd infra
docker compose down
cd ..
```

### Restart Services
```bash
cd infra
docker compose restart
cd ..
```

## Troubleshooting

### "Python not found"
Make sure Python 3.9+ is installed:
```bash
python3 --version
```

### "Docker not found"
Install Docker Desktop from https://www.docker.com/products/docker-desktop

### "ModuleNotFoundError: No module named 'kafka'"
Activate the virtual environment:
```bash
source venv/bin/activate  # macOS/Linux
# or
venv\Scripts\activate  # Windows
```

### "Kafka connection refused"
Wait a few more seconds for Kafka to start:
```bash
sleep 10
```

Or manually check:
```bash
docker compose -f infra/docker-compose.yml ps
# Wait until kafka shows "Up"
```

### "Streamlit not found"
Make sure venv is activated and dependencies are installed:
```bash
source venv/bin/activate
pip install -r requirements.txt
```

## Project Structure

```
ml_realtime_patternrec_kafka/
├── src/                    # Source code
│   ├── producer/          # Data generation
│   ├── consumer/          # ML classification
│   ├── model/             # Training
│   ├── dashboard/         # Visualization
│   └── config.py          # Configuration
├── infra/                 # Docker setup
├── setup_local.sh         # Complete setup (recommended)
├── quick_setup.sh         # Quick setup
├── run_local.sh           # Interactive menu
├── requirements.txt       # Python dependencies
└── README.md              # Full documentation
```

## Configuration

All settings are in `src/config.py`. You can modify:

```python
# Kafka
KAFKA_BOOTSTRAP_SERVERS = 'localhost:9092'

# Producer
PRODUCER_MESSAGE_RATE = 1  # messages per second

# Dashboard
DASHBOARD_HISTORY_LIMIT = 100
DASHBOARD_RERUN_INTERVAL = 2  # seconds
```

After changes, restart the components.

## Next Steps

- 📖 Read [README.md](README.md) for full documentation
- 🔧 Check [COMMANDS.md](COMMANDS.md) for all commands
- 🏗️ See [STRUCTURE.md](STRUCTURE.md) for project architecture
- 🤝 Read [CONTRIBUTING.md](CONTRIBUTING.md) to contribute

## Testing

Verify everything works:

```bash
# In terminal with venv activated
bash scripts/pre-push-check.sh
```

## Performance Tips

- **Increase message rate**: Edit `PRODUCER_MESSAGE_RATE` in `src/config.py`
- **Increase history limit**: Edit `DASHBOARD_HISTORY_LIMIT` in `src/config.py`
- **Adjust refresh rate**: Edit `DASHBOARD_RERUN_INTERVAL` in `src/config.py`

## Stopping Everything

When you're done:

```bash
# In each terminal
Ctrl+C

# Stop Docker services
cd infra
docker compose down
cd ..

# Deactivate virtual environment (optional)
deactivate
```

## FAQ

**Q: Can I run this on Windows?**
A: Yes, use Windows Subsystem for Linux (WSL) or Git Bash, or use Docker Desktop which handles most setup.

**Q: How do I use a different Python version?**
A: Update `python3` to your desired version in the setup scripts. Check `python3.11 --version`, for example.

**Q: Can I run just the dashboard without producer/consumer?**
A: Yes, but you won't see any data. Run all 3 components for full functionality.

**Q: How do I modify the ML model?**
A: See [STRUCTURE.md](STRUCTURE.md) for model architecture, then edit `src/model/train.py`.

**Q: Where is the trained model stored?**
A: In `pattern_classifier.pkl` (created after first setup).

**Q: How do I reset everything and start fresh?**
A: Run these commands:
```bash
rm -f training_data.csv pattern_classifier.pkl
cd infra && docker compose down && cd ..
rm -rf venv
bash setup_local.sh
```

## Performance Specifications

- **Producer Rate:** 1 message/second (configurable)
- **Classification Latency:** < 10ms per sample
- **Dashboard Update:** Every 2 seconds
- **Data History:** Last 100 predictions

## Getting Help

- Check [README.md](README.md) - Full documentation
- See [COMMANDS.md](COMMANDS.md) - All commands
- Read [STRUCTURE.md](STRUCTURE.md) - Code structure
- Open an [Issue](https://github.com/yourusername/ml_realtime_patternrec_kafka/issues) on GitHub

## Enjoy! 🚀

You're now running a production-grade ML streaming pipeline locally!

---

*Last updated: 2025-12-06*
