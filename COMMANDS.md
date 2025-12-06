# New Module Commands

After restructuring, use these commands to run the pipeline:

## Setup (One-time)

```bash
# Generate training data
python -m src.model.data_generator

# Train the model
python -m src.model.train
```

## Running the Pipeline (3 Terminals)

### Terminal 1: Producer
```bash
conda activate myllmsenv25
python -m src.producer.main
```

### Terminal 2: Consumer
```bash
conda activate myllmsenv25
python -m src.consumer.main
```

### Terminal 3: Dashboard
```bash
conda activate myllmsenv25
streamlit run src/dashboard/app.py
```

## Docker Management

```bash
# Start infrastructure
cd infra
docker compose up -d

# Check status
docker compose ps

# Stop infrastructure
docker compose down
```

## Alternative: Using Setup Script

```bash
# One-time setup (Docker + Training)
bash scripts/setup.sh

# Interactive launcher for components
bash scripts/run.sh
```

## Old Commands (Deprecated)

These old commands no longer work - use new module structure:
```
# ❌ OLD (don't use)
python producer.py
python ml_consumer.py
streamlit run streamlit_dashboard.py

# ✅ NEW (use these)
python -m src.producer.main
python -m src.consumer.main
streamlit run src/dashboard/app.py
```

## Troubleshooting

If you get `ModuleNotFoundError`:
1. Ensure you're in the project root directory
2. Run `conda activate myllmsenv25`
3. Make sure dependencies are installed: `pip install -r requirements.txt`

If Kafka connection fails:
1. Start Docker: `cd infra && docker compose up -d`
2. Wait 5 seconds for Kafka to initialize
3. Verify: `docker compose ps`
