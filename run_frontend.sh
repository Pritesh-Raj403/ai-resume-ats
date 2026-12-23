#!/usr/bin/env bash
cd "$(dirname "$0")"
source venv/bin/activate
streamlit run frontend/streamlit_app.py
