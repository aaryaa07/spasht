# Spasht React + Python App

This folder contains a new local-run setup for the Spasht speech-to-text experience.

## Run locally

### 1) Start the Python backend

```bash
cd spasht-react-app/backend
python3 -m venv .venv
source .venv/bin/activate
pip install fastapi uvicorn
python app.py
```

### 2) Start the React frontend

```bash
cd spasht-react-app/frontend
npm install
npm run dev
```

Then open http://localhost:5173.
