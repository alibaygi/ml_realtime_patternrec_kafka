#!/bin/bash
# Quick Local Development Setup
# For those who already have Python and Docker installed

set -e

echo "🚀 Quick Setup - Assuming Python 3.9+ and Docker are installed"
echo ""

# Step 1: Create venv
if [ ! -d "venv" ]; then
    echo "Creating virtual environment..."
    python3 -m venv venv
fi

# Step 2: Activate venv
source venv/bin/activate

# Step 3: Install deps
echo "Installing dependencies..."
pip install -q -r requirements.txt

# Step 4: Start Docker
echo "Starting Docker services..."
cd infra
docker compose up -d -q
cd ..

echo "Waiting for Kafka..."
sleep 5

# Step 5: Train model
echo "Generating training data and training model..."
python -m src.model.data_generator > /dev/null
python -m src.model.train > /dev/null

echo ""
echo "✅ Setup complete!"
echo ""
echo "Run in 3 separate terminals:"
echo "  1. source venv/bin/activate && python -m src.producer.main"
echo "  2. source venv/bin/activate && python -m src.consumer.main"
echo "  3. source venv/bin/activate && streamlit run src/dashboard/app.py"
echo ""
