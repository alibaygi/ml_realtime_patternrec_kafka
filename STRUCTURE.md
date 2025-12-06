# Project Structure Guide

## Directory Overview

```
ml_realtime_patternrec_kafka/
├── infra/                      # Infrastructure & DevOps
│   └── docker-compose.yml      # Docker services definition
│
├── src/                        # Source code
│   ├── __init__.py
│   ├── config.py               # Centralized configuration
│   │
│   ├── producer/               # Data producer module
│   │   ├── __init__.py
│   │   ├── main.py             # Producer entry point
│   │   └── pattern_generator.py # Pattern generation logic
│   │
│   ├── consumer/               # ML consumer module
│   │   ├── __init__.py
│   │   └── main.py             # Consumer entry point
│   │
│   ├── model/                  # ML model module
│   │   ├── __init__.py
│   │   ├── train.py            # Model training pipeline
│   │   └── data_generator.py   # Training data generation
│   │
│   └── dashboard/              # Visualization module
│       ├── __init__.py
│       └── app.py              # Streamlit dashboard
│
├── scripts/                    # Utility scripts
│   ├── setup.sh                # One-time setup
│   └── run.sh                  # Quick start
│
├── tests/                      # Unit tests
│   ├── __init__.py
│   ├── test_producer.py
│   ├── test_consumer.py
│   └── test_model.py
│
├── requirements.txt            # Python dependencies
├── setup.py                    # Package metadata
├── .gitignore                  # Git ignore rules
├── README.md                   # Project documentation
├── CONTRIBUTING.md             # Contribution guidelines
├── LICENSE                     # MIT License
└── CHANGELOG.md                # Version history
```

## Module Descriptions

### `infra/`
**Purpose:** Infrastructure-as-Code for deployment
- Contains Docker Compose configuration
- Manages Kafka, Zookeeper, and supporting services
- Isolated from application code for easy DevOps management

### `src/config.py`
**Purpose:** Centralized configuration management
- Kafka connection parameters
- Producer/Consumer settings
- Model paths and training parameters
- Dashboard UI configuration

### `src/producer/`
**Purpose:** Data source - Generates synthetic patterns
- `pattern_generator.py`: Core pattern generation logic
- `main.py`: Kafka producer that sends patterns to raw-patterns topic
- Runs independently in production

### `src/consumer/`
**Purpose:** ML inference engine
- Consumes raw patterns from Kafka
- Loads pre-trained model
- Performs classification
- Publishes predictions to predictions topic

### `src/model/`
**Purpose:** ML pipeline components
- `data_generator.py`: Creates synthetic training data
- `train.py`: Trains SVC classifier and saves model artifact

### `src/dashboard/`
**Purpose:** Real-time visualization
- Streamlit web application
- Consumes predictions from Kafka
- Displays metrics, charts, and statistics

### `scripts/`
**Purpose:** Operational scripts
- `setup.sh`: Initial environment setup (Docker, model training)
- `run.sh`: Interactive launcher for pipeline components

### `tests/`
**Purpose:** Unit and integration tests
- Tests for each module (placeholder for future expansion)
- Run with: `pytest tests/`

## Import Structure

Modules should import from parent `src` directory:

```python
# In src/consumer/main.py
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent.parent))

from config import KAFKA_BOOTSTRAP_SERVERS
from model.train import load_model
```

## Adding New Features

1. **New data source?** → Create `src/producer/new_source.py`
2. **New ML model?** → Add to `src/model/`
3. **New visualization?** → Extend `src/dashboard/app.py`
4. **Infrastructure changes?** → Update `infra/docker-compose.yml`

## Naming Conventions

- **Files:** `snake_case.py`
- **Functions:** `snake_case()`
- **Classes:** `PascalCase`
- **Constants:** `UPPER_SNAKE_CASE`

## Configuration Locations

| Item | Location |
|------|----------|
| Python deps | `requirements.txt` |
| Package metadata | `setup.py` |
| Runtime config | `src/config.py` |
| Infrastructure | `infra/docker-compose.yml` |
| Build scripts | `scripts/` |
