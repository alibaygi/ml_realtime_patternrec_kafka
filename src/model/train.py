"""
Model training script using Scikit-learn SVC.
"""

import pandas as pd
from sklearn.model_selection import train_test_split
from sklearn.svm import SVC
from sklearn.metrics import classification_report
import joblib
import sys
from pathlib import Path

# Add parent directory to path for imports
sys.path.insert(0, str(Path(__file__).parent.parent))

from config import TRAINING_DATA_FILE, MODEL_FILE
from model.data_generator import generate_training_data


def main():
    """Main training pipeline."""
    
    # Generate training data if it doesn't exist
    if not Path(TRAINING_DATA_FILE).exists():
        print(f"Training data not found. Generating {TRAINING_DATA_FILE}...")
        generate_training_data()
    else:
        print(f"Loading existing training data from {TRAINING_DATA_FILE}...")
    
    df = pd.read_csv(TRAINING_DATA_FILE)

    # 1. Prepare Data
    X = df.drop('label', axis=1)  # Features
    y = df['label']                # Target labels

    X_train, X_test, y_train, y_test = train_test_split(
        X, y, test_size=0.2, random_state=42
    )

    print(f"Training a Support Vector Machine (SVC) model...")
    print(f"  Training samples: {len(X_train)}")
    print(f"  Test samples: {len(X_test)}")

    # 2. Train Model
    model = SVC(kernel='linear', C=1).fit(X_train, y_train)

    # 3. Evaluate Model
    y_pred = model.predict(X_test)
    print("\n--- Model Evaluation ---")
    print(classification_report(y_test, y_pred))

    # 4. Save Model
    joblib.dump(model, MODEL_FILE)
    print(f"\n✅ Model saved as {MODEL_FILE}")


if __name__ == '__main__':
    main()
