# 🚀 Real-Time ML Pattern Recognition Pipeline

A complete, end-to-end Machine Learning streaming pipeline for real-time pattern recognition using **Apache Kafka**, **Scikit-learn**, and **Streamlit**.

## ⚡ Quick Start

**Get running in 5 minutes:**

```bash
git clone <your-repo>
cd ml_realtime_patternrec_kafka
bash setup_local.sh    # Automated setup (1 minute)
bash run_local.sh      # Interactive menu to run components
```

Then open **http://localhost:8501** to see the live dashboard!

👉 **[Full Getting Started Guide →](GETTING_STARTED.md)**

## Features

✨ **Key Capabilities:**
- 🔄 Real-time data streaming with Apache Kafka
- 🧠 ML model inference on streaming data (SVC classifier)
- 📊 Interactive Streamlit dashboard with live visualizations
- 🐳 Docker-based infrastructure for easy deployment
- 📦 Production-ready project structure
- 🧪 Comprehensive documentation and examples

## Architecture

```
Producer (Data Generation)
    ↓ (raw-patterns topic)
Kafka Broker
    ↓
Consumer (ML Classification)
    ↓ (predictions topic)
Kafka Broker
    ↓
Dashboard (Visualization)
```

| Component | Description |
|-----------|-------------|
| **Producer** | Generates synthetic patterns (Class A, B, or Random Noise) |
| **ML Consumer** | Reads patterns, classifies using trained SVC model, publishes predictions |
| **Dashboard** | Real-time Streamlit visualization of predictions and statistics |

## Project Structure

```
ml_realtime_patternrec_kafka/
├── infra/
│   └── docker-compose.yml          # Docker Compose for Kafka, Zookeeper, etc.
├── src/
│   ├── config.py                   # Centralized configuration
│   ├── producer/
│   │   ├── main.py                 # Producer entry point
│   │   └── pattern_generator.py    # Pattern generation logic
│   ├── consumer/
│   │   └── main.py                 # Consumer entry point
│   ├── model/
│   │   ├── train.py                # Model training script
│   │   └── data_generator.py       # Training data generation
│   └── dashboard/
│       └── app.py                  # Streamlit dashboard
├── scripts/
│   ├── setup.sh                    # One-time setup script
│   └── run.sh                       # Quick start script
├── tests/                          # Unit tests (future)
├── requirements.txt                # Python dependencies
├── setup.py                        # Package setup
├── .gitignore                      # Git ignore rules
└── README.md                       # This file
```

## Prerequisites

- **Python 3.9+**
- **Docker & Docker Compose**
- **Conda** (recommended) or virtualenv

## Quick Start

### Option 1: Automated Setup (Recommended)

For the easiest setup with all validations:

```bash
# Clone the repository
git clone https://github.com/yourusername/ml_realtime_patternrec_kafka.git
cd ml_realtime_patternrec_kafka

# Run automated setup (handles everything)
bash setup_local.sh

# Run components interactively
bash run_local.sh
```

This script will:
- ✅ Check Python 3 and Docker
- ✅ Create virtual environment
- ✅ Install all dependencies
- ✅ Start Docker services
- ✅ Test Kafka connection
- ✅ Generate training data
- ✅ Train the ML model

Then use the interactive menu to run the producer, consumer, and dashboard.

Open your browser to **http://localhost:8501** to see the live dashboard!

### Option 2: Manual Setup (Do It Yourself)

If you prefer to set up step-by-step:

```bash
# Clone the repository
git clone https://github.com/yourusername/ml_realtime_patternrec_kafka.git
cd ml_realtime_patternrec_kafka
```

**1. Install Dependencies**

```bash
pip install -r requirements.txt
```

Or with conda:
```bash
conda create -n ml-pipeline python=3.11
conda activate ml-pipeline
pip install -r requirements.txt
```

**2. Start Docker Services**

```bash
cd infra
docker compose up -d
cd ..
```

**3. Generate Training Data & Train Model**

```bash
python -m src.model.data_generator
python -m src.model.train
```

**4. Run the Pipeline (3 Terminals)**

Open 3 separate terminal windows:

**Terminal 1 - Producer:**
```bash
python -m src.producer.main
```

**Terminal 2 - Consumer:**
```bash
python -m src.consumer.main
```

**Terminal 3 - Dashboard:**
```bash
streamlit run src/dashboard/app.py
```

Open your browser to **http://localhost:8501** to see the live dashboard!

## Configuration

Edit `src/config.py` to customize:

```python
# Kafka
KAFKA_BOOTSTRAP_SERVERS = 'localhost:9092'
KAFKA_PRODUCER_TOPIC = 'raw-patterns'
KAFKA_PREDICTIONS_TOPIC = 'predictions'

# Producer
PRODUCER_SEQUENCE_LENGTH = 10
PRODUCER_MESSAGE_RATE = 1  # messages per second

# Dashboard
DASHBOARD_HISTORY_LIMIT = 100
DASHBOARD_RERUN_INTERVAL = 2  # seconds
```

## Pattern Types

The producer generates three types of patterns:

| Pattern | Description | Features |
|---------|-------------|----------|
| **Class A** | Linear ascending sequence | [0, 1, 2, ..., 9] + noise |
| **Class B** | Sine wave | sin(0 to 2π) + noise |
| **None** | Random noise | Uniform random [0, 2] |

## Dashboard Features

- 📊 **Real-time metrics** (Current pattern, Total predictions, Latest ID)
- 📈 **Pattern distribution** (Bar chart of class counts)
- 📉 **Statistics** (Individual class counts)
- 🔄 **Live updates** (Automatic refresh every 2 seconds)

## Docker Management

Start containers:
```bash
cd infra
docker compose up -d
```

Check status:
```bash
docker compose ps
```

Stop containers:
```bash
docker compose down
```

View logs:
```bash
docker compose logs kafka
```

## Development

### Running Tests

```bash
pytest tests/
```

### Code Formatting

```bash
black src/
```

### Linting

```bash
pylint src/
```

## Troubleshooting

### Kafka Connection Error
```
❌ ERROR: Failed to connect to Kafka at localhost:9092
```
**Solution:** Make sure Docker containers are running:
```bash
cd infra && docker compose up -d
```

### Model Not Found
```
❌ ERROR: Model file 'pattern_classifier.pkl' not found
```
**Solution:** Train the model first:
```bash
python -m src.model.train
```

### Streamlit Missing kafka-python
Ensure you're using the correct Python environment:
```bash
conda activate ml-pipeline
pip install kafka-python
streamlit run src/dashboard/app.py
```

## Performance Metrics

- **Producer Rate:** 1 message/second (configurable)
- **Classification Latency:** < 10ms per sample
- **Dashboard Update Interval:** 2 seconds
- **Max History:** 100 predictions

## Future Enhancements

- [ ] Support for multiple ML models
- [ ] Model versioning and A/B testing
- [ ] Advanced visualizations (ROC curves, confusion matrices)
- [ ] REST API for external integrations
- [ ] Kubernetes deployment support
- [ ] Prometheus metrics export

## Contributing

Contributions are welcome! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Citation

If you use this project in your research, please cite:

```bibtex
@software{ml_realtime_2025,
  author = {Your Name},
  title = {Real-Time ML Pattern Recognition Pipeline with Kafka},
  year = {2025},
  url = {https://github.com/yourusername/ml_realtime_patternrec_kafka}
}
```

## Support

For issues and questions:
- 📖 Check the [Troubleshooting](#troubleshooting) section
- 🐛 Open an [Issue](https://github.com/yourusername/ml_realtime_patternrec_kafka/issues)
- 💬 Start a [Discussion](https://github.com/yourusername/ml_realtime_patternrec_kafka/discussions)

## Acknowledgments

- Apache Kafka for high-throughput streaming
- Scikit-learn for machine learning
- Streamlit for interactive dashboards
- Confluent for Docker images

---

Made with ❤️ for the ML community
