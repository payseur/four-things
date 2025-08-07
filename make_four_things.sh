#!/bin/bash

# Exit immediately on error
set -e

# Check if a name was provided
if [ -z "$1" ]; then
  echo "Usage: $0 <project_name>"
  exit 1
fi

# Assign the parameter
PROJECT_NAME="$1"

# Create the main directory
mkdir -p "$PROJECT_NAME"

# Create subdirectories
mkdir -p "$PROJECT_NAME/output" "$PROJECT_NAME/data" "$PROJECT_NAME/final"

# Copy and rename the notebook
cp "template.ipynb" "$PROJECT_NAME/${PROJECT_NAME}_four_things.ipynb"

echo "Project '$PROJECT_NAME' set up successfully."

