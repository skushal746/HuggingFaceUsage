#!/bin/bash

# check if uv is installed
if ! command -v uv &> /dev/null
then
    echo "uv is not installed. Please install it first."
    exit 1
fi

# Initialize uv venv if not exists
if [ ! -d ".venv" ]; then
    echo "Initializing uv virtual environment..."
    uv venv
else
    echo "Virtual environment already exists."
fi

# Install dependencies from requirements.txt if it exists
if [ -f "requirements.txt" ]; then
    echo "Installing dependencies from requirements.txt using uv..."
    uv pip install -r requirements.txt
else
    echo "requirements.txt not found. Skipping installation."
fi

# Instructions to activate
echo "--------------------------------------------------"
echo "Setup complete! To activate the environment, run:"
echo "source .venv/bin/activate"
echo "--------------------------------------------------"

# If sourced, activate the environment immediately
if [[ "${BASH_SOURCE[0]}" != "${0}" ]]; then
    echo "Activating the environment in the current shell..."
    source .venv/bin/activate
fi
