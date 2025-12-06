"""
Kafka Consumer: Reads raw patterns and performs ML classification.
"""

from kafka import KafkaConsumer, KafkaProducer
import json
import time
import numpy as np
import joblib
import sys
from pathlib import Path

# Add parent directory to path for imports
sys.path.insert(0, str(Path(__file__).parent.parent))

from config import (
    KAFKA_BOOTSTRAP_SERVERS,
    KAFKA_PRODUCER_TOPIC,
    KAFKA_PREDICTIONS_TOPIC,
    MODEL_FILE
)


def load_model(model_path):
    """Load pre-trained ML model."""
    try:
        classifier = joblib.load(model_path)
        print(f"🧠 Model '{model_path}' loaded successfully.")
        return classifier
    except FileNotFoundError:
        print(f"❌ ERROR: Model file '{model_path}' not found.")
        print(f"   Please run the training script first: python -m src.model.train")
        sys.exit(1)


def classify_pattern(classifier, features):
    """
    Uses the loaded Scikit-learn model for classification.
    
    Args:
        classifier: Trained ML model
        features: Feature vector for the pattern
        
    Returns:
        Predicted class label
    """
    input_features = np.array(features).reshape(1, -1)
    prediction = classifier.predict(input_features)
    return prediction[0]


def main():
    """Main consumer loop."""
    
    # Load Model
    classifier = load_model(MODEL_FILE)
    
    # Setup Kafka Consumer
    try:
        consumer = KafkaConsumer(
            KAFKA_PRODUCER_TOPIC,
            bootstrap_servers=KAFKA_BOOTSTRAP_SERVERS,
            auto_offset_reset='earliest',
            value_deserializer=lambda x: json.loads(x.decode('utf-8'))
        )
        print(f"✅ Connected to Kafka Consumer (topic: {KAFKA_PRODUCER_TOPIC})")
    except Exception as e:
        print(f"❌ ERROR: Failed to connect to Kafka Consumer at {KAFKA_BOOTSTRAP_SERVERS}")
        print(f"   Details: {e}")
        print("   Make sure Docker is running: docker compose up -d")
        sys.exit(1)

    try:
        producer = KafkaProducer(
            bootstrap_servers=KAFKA_BOOTSTRAP_SERVERS,
            value_serializer=lambda v: json.dumps(v).encode('utf-8')
        )
        print(f"✅ Connected to Kafka Producer (topic: {KAFKA_PREDICTIONS_TOPIC})")
    except Exception as e:
        print(f"❌ ERROR: Failed to connect to Kafka Producer at {KAFKA_BOOTSTRAP_SERVERS}")
        print(f"   Details: {e}")
        sys.exit(1)

    print("🧠 Starting ML processing pipeline...")

    try:
        for msg in consumer:
            raw_data = msg.value
            
            # Prediction step
            predicted_class = classify_pattern(classifier, raw_data['features'])
            
            # Package result
            prediction_result = {
                "id": raw_data['id'],
                "predicted_class": predicted_class,
                "true_label": raw_data['true_label'],
                "timestamp": time.time()
            }
            
            # Publish result
            producer.send(KAFKA_PREDICTIONS_TOPIC, value=prediction_result)
            
            print(f"Processed ID {raw_data['id']} | Predicted: {predicted_class} (True: {raw_data['true_label']})")
            
    except KeyboardInterrupt:
        print("\n🛑 Stopping ML Consumer...")
        consumer.close()
        producer.close()


if __name__ == '__main__':
    main()
