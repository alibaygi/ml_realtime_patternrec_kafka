"""
Kafka Producer: Generates and sends synthetic pattern data.
"""

from kafka import KafkaProducer
import json
import time
import sys
from pathlib import Path

# Add parent directory to path for imports
sys.path.insert(0, str(Path(__file__).parent.parent))

from config import KAFKA_BOOTSTRAP_SERVERS, KAFKA_PRODUCER_TOPIC, PRODUCER_MESSAGE_RATE
from producer.pattern_generator import generate_pattern


def main():
    """Main producer loop."""
    
    # Initialize Kafka Producer
    try:
        producer = KafkaProducer(
            bootstrap_servers=KAFKA_BOOTSTRAP_SERVERS,
            value_serializer=lambda v: json.dumps(v).encode('utf-8')
        )
        print(f"✅ Connected to Kafka at {KAFKA_BOOTSTRAP_SERVERS}")
    except Exception as e:
        print(f"❌ ERROR: Failed to connect to Kafka at {KAFKA_BOOTSTRAP_SERVERS}")
        print(f"   Details: {e}")
        print("   Make sure Docker is running: docker compose up -d")
        sys.exit(1)

    print(f"🌡️ Starting pattern generation for topic: {KAFKA_PRODUCER_TOPIC}")
    print(f"📤 Sending {PRODUCER_MESSAGE_RATE} message(s) per second")

    try:
        pattern_id = 0
        while True:
            data = generate_pattern(pattern_id)
            producer.send(KAFKA_PRODUCER_TOPIC, value=data)
            
            print(f"Sent: ID {data['id']}, Label: {data['true_label']}")
            
            time.sleep(1 / PRODUCER_MESSAGE_RATE)
            pattern_id += 1
            
    except KeyboardInterrupt:
        print("\n🛑 Stopping producer...")
        producer.close()


if __name__ == '__main__':
    main()
