"""
Training data generator for pattern classification model.
"""

import numpy as np
import pandas as pd
import random
from pathlib import Path


def generate_training_sample(pattern_type, sequence_length=10):
    """
    Generates features for a given pattern type.
    
    Args:
        pattern_type: 'A', 'B', or 'None'
        sequence_length: Length of the feature vector
        
    Returns:
        Tuple of (features, pattern_type)
    """
    if pattern_type == 'A':
        # Class A: Simple ascending linear pattern + noise
        data = np.arange(sequence_length) + random.uniform(0, 0.5)
    elif pattern_type == 'B':
        # Class B: Simple sine wave pattern + noise
        x = np.linspace(0, 2 * np.pi, sequence_length)
        data = np.sin(x) + random.uniform(-0.5, 0.5)
    else:
        # Class None: Random noise
        data = np.random.rand(sequence_length) * 2
        
    return data.tolist(), pattern_type


def generate_training_data(num_samples=1000, output_file='training_data.csv'):
    """
    Generate training dataset.
    
    Args:
        num_samples: Number of training samples to generate
        output_file: Path to save the CSV file
    """
    data_list = []

    print(f"Generating {num_samples} training samples...")

    for i in range(num_samples):
        # Choose label randomly for balanced classes
        label = random.choice(['A', 'B', 'None'])
        features, _ = generate_training_sample(label)
        
        # Create a flat list: [feature_0, feature_1, ..., feature_9, label]
        row = features + [label]
        data_list.append(row)

    # Create column names (f_0 to f_9 for features, plus one for the label)
    feature_cols = [f'f_{i}' for i in range(10)]
    columns = feature_cols + ['label']

    df = pd.DataFrame(data_list, columns=columns)

    # Save the dataset
    df.to_csv(output_file, index=False)
    print(f"✅ Training data saved to {output_file}")
    
    return df
