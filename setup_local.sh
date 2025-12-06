#!/bin/bash
# Complete Setup Script for ml_realtime_patternrec_kafka
# Runs everything needed to get the project working locally

set -e  # Exit on error

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║   ML REALTIME PATTERN RECOGNITION - COMPLETE SETUP             ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Step 1: Check Python
echo -e "${YELLOW}Step 1: Checking Python...${NC}"
if ! command -v python3 &> /dev/null; then
    echo -e "${RED}❌ Python 3 not found. Please install Python 3.9+${NC}"
    exit 1
fi
PYTHON_VERSION=$(python3 --version | awk '{print $2}')
echo -e "${GREEN}✅ Python $PYTHON_VERSION found${NC}"
echo ""

# Step 2: Check Docker
echo -e "${YELLOW}Step 2: Checking Docker...${NC}"
if ! command -v docker &> /dev/null; then
    echo -e "${RED}❌ Docker not found. Please install Docker${NC}"
    exit 1
fi
DOCKER_VERSION=$(docker --version | awk '{print $3}' | sed 's/,//')
echo -e "${GREEN}✅ Docker $DOCKER_VERSION found${NC}"
echo ""

# Step 3: Create Virtual Environment
echo -e "${YELLOW}Step 3: Creating Python Virtual Environment...${NC}"
if [ ! -d "venv" ]; then
    python3 -m venv venv
    echo -e "${GREEN}✅ Virtual environment created${NC}"
else
    echo -e "${GREEN}✅ Virtual environment already exists${NC}"
fi

# Activate virtual environment
source venv/bin/activate
echo -e "${GREEN}✅ Virtual environment activated${NC}"
echo ""

# Step 4: Install Dependencies
echo -e "${YELLOW}Step 4: Installing Python Dependencies...${NC}"
pip install --upgrade pip setuptools wheel > /dev/null 2>&1
pip install -r requirements.txt
echo -e "${GREEN}✅ Dependencies installed${NC}"
echo ""

# Step 5: Start Docker Services
echo -e "${YELLOW}Step 5: Starting Docker Services...${NC}"
cd infra
docker compose up -d
cd ..

echo -e "${GREEN}✅ Docker services started${NC}"
echo "   Waiting for Kafka to be ready..."
sleep 10

# Test Kafka connection
echo -e "${YELLOW}Step 6: Testing Kafka Connection...${NC}"
if python -c "from kafka import KafkaProducer; KafkaProducer(bootstrap_servers='localhost:9092').close()" 2>/dev/null; then
    echo -e "${GREEN}✅ Kafka is ready${NC}"
else
    echo -e "${RED}⚠️  Kafka not ready yet, continuing anyway...${NC}"
fi
echo ""

# Step 7: Generate Training Data
echo -e "${YELLOW}Step 7: Generating Training Data...${NC}"
python -m src.model.data_generator
echo -e "${GREEN}✅ Training data generated${NC}"
echo ""

# Step 8: Train Model
echo -e "${YELLOW}Step 8: Training ML Model...${NC}"
python -m src.model.train
echo -e "${GREEN}✅ Model trained and saved${NC}"
echo ""

# Summary
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║              ✅ SETUP COMPLETE!                                ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""
echo "Your environment is ready! To run the pipeline, open 3 terminals:"
echo ""
echo -e "${GREEN}Terminal 1 - Producer (generates patterns):${NC}"
echo "  source venv/bin/activate"
echo "  python -m src.producer.main"
echo ""
echo -e "${GREEN}Terminal 2 - Consumer (ML classification):${NC}"
echo "  source venv/bin/activate"
echo "  python -m src.consumer.main"
echo ""
echo -e "${GREEN}Terminal 3 - Dashboard (visualization):${NC}"
echo "  source venv/bin/activate"
echo "  streamlit run src/dashboard/app.py"
echo ""
echo -e "${GREEN}Open browser to: http://localhost:8501${NC}"
echo ""
echo "To stop everything:"
echo "  Ctrl+C in each terminal"
echo "  cd infra && docker compose down"
echo ""
