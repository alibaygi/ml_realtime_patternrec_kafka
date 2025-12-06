"""
Streamlit Dashboard for Real-Time Pattern Recognition.
"""

import streamlit as st
from kafka import KafkaConsumer
import json
import time
import pandas as pd
from collections import deque
import plotly.graph_objects as go
import sys
from pathlib import Path

# Add parent directory to path for imports
sys.path.insert(0, str(Path(__file__).parent.parent))

from config import (
    KAFKA_BOOTSTRAP_SERVERS,
    KAFKA_PREDICTIONS_TOPIC,
    DASHBOARD_HISTORY_LIMIT,
    DASHBOARD_RERUN_INTERVAL
)


# Color mapping for patterns
COLOR_MAP = {'A': '#00FF00', 'B': '#0000FF', 'None': '#FF0000'}
COLOR_LABELS = {'A': 'Class A (Linear)', 'B': 'Class B (Sine)', 'None': 'Random Noise'}

# --- Initialize Streamlit State ---
if 'history' not in st.session_state:
    st.session_state.history = deque(maxlen=DASHBOARD_HISTORY_LIMIT)

if 'last_update' not in st.session_state:
    st.session_state.last_update = time.time()


# --- Kafka Consumer Setup (Cached to run only once) ---
@st.cache_resource
def get_kafka_consumer():
    """Initialize Kafka consumer."""
    try:
        consumer = KafkaConsumer(
            KAFKA_PREDICTIONS_TOPIC,
            bootstrap_servers=KAFKA_BOOTSTRAP_SERVERS,
            auto_offset_reset='latest',
            enable_auto_commit=True,
            value_deserializer=lambda x: json.loads(x.decode('utf-8')),
            consumer_timeout_ms=1000
        )
        return consumer
    except Exception as e:
        st.error(f"Failed to connect to Kafka: {e}")
        return None


consumer = get_kafka_consumer()

st.set_page_config(layout="wide", page_title="Pattern Recognition Dashboard")
st.title("📊 Real-Time Pattern Recognition Dashboard")
st.markdown("---")

# Create layout
col1, col2, col3 = st.columns(3)

# --- Attempt to read new messages from Kafka ---
if consumer:
    try:
        for msg in consumer:
            st.session_state.history.append(msg.value)
            st.session_state.last_update = time.time()
    except:
        pass

# --- Display Dashboard ---
if st.session_state.history:
    latest_data = st.session_state.history[-1]
    predicted_class = latest_data['predicted_class']
    
    # 1. Current Pattern Status
    with col1:
        st.metric(
            label="🎯 Current Pattern",
            value=COLOR_LABELS.get(predicted_class, predicted_class),
            delta=f"True: {COLOR_LABELS.get(latest_data['true_label'], latest_data['true_label'])}"
        )
    
    # 2. Predictions Count
    with col2:
        st.metric(
            label="📈 Total Predictions",
            value=len(st.session_state.history)
        )
    
    # 3. Latest ID
    with col3:
        st.metric(
            label="🔢 Latest ID",
            value=latest_data['id']
        )
    
    st.markdown("---")
    
    # --- Bar Chart for Class Distribution ---
    st.subheader("Pattern Distribution")
    
    history_df = pd.DataFrame(st.session_state.history)
    
    # Count occurrences of each class
    class_counts = history_df['predicted_class'].value_counts().to_dict()
    
    # Ensure all classes are represented
    all_classes = ['A', 'B', 'None']
    for cls in all_classes:
        if cls not in class_counts:
            class_counts[cls] = 0
    
    # Create bar chart
    fig = go.Figure()
    fig.add_trace(go.Bar(
        x=['Class A (Linear)', 'Class B (Sine)', 'Random Noise'],
        y=[class_counts['A'], class_counts['B'], class_counts['None']],
        marker=dict(color=['#00FF00', '#0000FF', '#FF0000']),
        text=[class_counts['A'], class_counts['B'], class_counts['None']],
        textposition='auto',
    ))
    
    fig.update_layout(
        title="Prediction Counts by Pattern Class",
        xaxis_title="Pattern Class",
        yaxis_title="Count",
        height=400,
        showlegend=False,
        margin=dict(l=50, r=50, t=50, b=50)
    )
    
    st.plotly_chart(fig, use_container_width=True)
    
    st.markdown("---")
    
    # --- Statistics ---
    st.subheader("Statistics")
    col1, col2, col3 = st.columns(3)
    
    with col1:
        count_a = (history_df['predicted_class'] == 'A').sum()
        st.metric("Class A Count", count_a)
    
    with col2:
        count_b = (history_df['predicted_class'] == 'B').sum()
        st.metric("Class B Count", count_b)
    
    with col3:
        count_none = (history_df['predicted_class'] == 'None').sum()
        st.metric("Random Noise Count", count_none)
    
    st.caption(f"Last update: {time.strftime('%H:%M:%S', time.localtime(st.session_state.last_update))}")

else:
    st.info("⏳ Waiting for predictions from Kafka... Make sure producer and consumer are running!")

# Rerun periodically for continuous updates
time.sleep(DASHBOARD_RERUN_INTERVAL)
st.rerun()
