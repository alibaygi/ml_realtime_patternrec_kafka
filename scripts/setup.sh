#!/bin/bash
# Quick start script for the ML Realtime Pattern Recognition Pipeline

echo "🚀 ML Realtime Pattern Recognition - Quick Start"
echo "=============================================="
echo ""

# Check if Docker is running
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    exit 1
fi

echo "📦 Starting Docker containers..."
cd infra
docker compose up -d
cd ..

echo "⏳ Waiting for Kafka to be ready..."
sleep 5

echo "📚 Generating training data..."
python -m src.model.data_generator

echo "🧠 Training model..."
python -m src.model.train

echo ""
echo "✅ Setup complete! Ready to run the pipeline."
echo ""
echo "📝 Run the pipeline in 3 separate terminals:"
echo "  Terminal 1: python -m src.producer.main"
echo "  Terminal 2: python -m src.consumer.main"
echo "  Terminal 3: streamlit run src/dashboard/app.py"
echo ""
