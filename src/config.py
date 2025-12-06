"""
Configuration settings for the ML streaming pipeline.
"""

# Kafka Configuration
KAFKA_BOOTSTRAP_SERVERS = 'localhost:9092'
KAFKA_PRODUCER_TOPIC = 'raw-patterns'
KAFKA_PREDICTIONS_TOPIC = 'predictions'

# Model Configuration
MODEL_FILE = 'pattern_classifier.pkl'
TRAINING_DATA_FILE = 'training_data.csv'

# Producer Configuration
PRODUCER_SEQUENCE_LENGTH = 10
PRODUCER_MESSAGE_RATE = 1  # messages per second

# Dashboard Configuration
DASHBOARD_HISTORY_LIMIT = 100
DASHBOARD_RERUN_INTERVAL = 2  # seconds

# Logging
LOG_LEVEL = 'INFO'
