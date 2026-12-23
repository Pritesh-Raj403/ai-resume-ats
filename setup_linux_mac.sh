#!/usr/bin/env bash
# One-time setup for Linux / macOS:  bash setup_linux_mac.sh
set -e
cd "$(dirname "$0")"

python3 -m venv venv
source venv/bin/activate
python -m pip install --upgrade pip
pip install -r requirements.txt
python -m spacy download en_core_web_md

if [ ! -f .env ]; then
  cp .env.example .env
  echo "Created .env - open it and paste your Supabase and Groq keys."
fi

echo "Setup finished. Fill .env, then run: bash run_backend.sh   and, in a second terminal: bash run_frontend.sh"
