#!/bin/bash
# Script to run the complete ML pipeline

echo "🚀 Starting ML Realtime Pattern Recognition Pipeline"
echo "=================================================="
echo ""
echo "Make sure to run this script in 3 separate terminals!"
echo ""
echo "This script starts the complete pipeline:"
echo "  - Producer: Generates synthetic patterns"
echo "  - Consumer: Classifies patterns using trained model"
echo "  - Dashboard: Visualizes results in real-time"
echo ""
echo "Choose which component to run:"
echo "  1. Producer"
echo "  2. Consumer"  
echo "  3. Dashboard"
echo ""
read -p "Enter your choice (1-3): " choice

case $choice in
    1)
        echo "Starting Producer..."
        python -m src.producer.main
        ;;
    2)
        echo "Starting Consumer..."
        python -m src.consumer.main
        ;;
    3)
        echo "Starting Dashboard..."
        conda activate myllmsenv25 2>/dev/null
        streamlit run src/dashboard/app.py
        ;;
    *)
        echo "Invalid choice"
        exit 1
        ;;
esac
