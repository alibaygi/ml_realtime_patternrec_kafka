"""
Pattern generator for creating synthetic ML training data.
"""

import random
import numpy as np


def generate_pattern(pattern_id, sequence_length=10):
    """
    Generates simple Class A, Class B, or random patterns.
    
    Args:
        pattern_id: Unique identifier for the pattern
        sequence_length: Length of the feature vector
        
    Returns:
        Dictionary containing pattern data and metadata
    """
    pattern_type = random.choice(['A', 'B', 'None'])
    
    if pattern_type == 'A':
        # Class A: Simple ascending linear pattern
        data = np.arange(sequence_length) + random.uniform(0, 0.5)
    elif pattern_type == 'B':
        # Class B: Simple sine wave pattern
        x = np.linspace(0, 2 * np.pi, sequence_length)
        data = np.sin(x) + random.uniform(-0.5, 0.5)
    else:
        # Class None: Random noise
        data = np.random.rand(sequence_length) * 2
        
    return {
        "id": pattern_id,
        "features": data.tolist(),
        "true_label": pattern_type
    }
