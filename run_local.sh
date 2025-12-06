#!/bin/bash
# Interactive Local Execution Script
# Run components with easy activation of virtual environment

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$SCRIPT_DIR"

# Activate virtual environment if it exists
if [ -d "venv" ]; then
    source venv/bin/activate
else
    echo "❌ Virtual environment not found. Run ./setup_local.sh first"
    exit 1
fi

# Show menu
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║          ML REALTIME PATTERN RECOGNITION - LOCAL RUN           ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""
echo "What would you like to run?"
echo ""
echo "1. Producer     (Generate synthetic patterns)"
echo "2. Consumer     (Classify patterns with ML)"
echo "3. Dashboard    (Real-time visualization)"
echo "4. All 3        (In background - requires tmux)"
echo "5. Check Status (Verify Docker & Kafka)"
echo "6. Stop All     (Stop Docker services)"
echo "0. Exit"
echo ""
read -p "Enter your choice (0-6): " choice

case $choice in
    1)
        echo ""
        echo "Starting Producer... (Ctrl+C to stop)"
        python -m src.producer.main
        ;;
    2)
        echo ""
        echo "Starting Consumer... (Ctrl+C to stop)"
        python -m src.consumer.main
        ;;
    3)
        echo ""
        echo "Starting Dashboard... (Ctrl+C to stop)"
        echo "Open browser to: http://localhost:8501"
        streamlit run src/dashboard/app.py
        ;;
    4)
        if command -v tmux &> /dev/null; then
            echo ""
            echo "Starting all components with tmux..."
            
            # Create tmux session
            tmux new-session -d -s ml-pipeline -x 200 -y 50
            
            # Window 1: Producer
            tmux new-window -t ml-pipeline -n producer
            tmux send-keys -t ml-pipeline:producer "cd '$SCRIPT_DIR' && source venv/bin/activate && python -m src.producer.main" Enter
            
            # Window 2: Consumer
            tmux new-window -t ml-pipeline -n consumer
            tmux send-keys -t ml-pipeline:consumer "cd '$SCRIPT_DIR' && source venv/bin/activate && python -m src.consumer.main" Enter
            
            # Window 3: Dashboard
            tmux new-window -t ml-pipeline -n dashboard
            tmux send-keys -t ml-pipeline:dashboard "cd '$SCRIPT_DIR' && source venv/bin/activate && streamlit run src/dashboard/app.py" Enter
            
            echo ""
            echo "✅ All components started!"
            echo ""
            echo "Attach to tmux session: tmux attach -t ml-pipeline"
            echo "Kill session: tmux kill-session -t ml-pipeline"
            echo ""
            echo "Open dashboard at: http://localhost:8501"
        else
            echo "❌ tmux not installed. Install with: brew install tmux"
            echo "Or run components manually in separate terminals"
        fi
        ;;
    5)
        echo ""
        echo "Checking Docker services..."
        docker compose -f infra/docker-compose.yml ps
        echo ""
        echo "Testing Kafka connection..."
        if python -c "from kafka import KafkaProducer; KafkaProducer(bootstrap_servers='localhost:9092').close()" 2>/dev/null; then
            echo "✅ Kafka is running and accessible"
        else
            echo "❌ Kafka is not accessible"
            echo "Start Docker: cd infra && docker compose up -d"
        fi
        ;;
    6)
        echo ""
        echo "Stopping Docker services..."
        cd infra
        docker compose down
        cd ..
        echo "✅ Services stopped"
        ;;
    0)
        echo "Goodbye!"
        exit 0
        ;;
    *)
        echo "Invalid choice. Please enter 0-6."
        ;;
esac

echo ""
