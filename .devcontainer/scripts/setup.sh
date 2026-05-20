#!/bin/bash
set -e

echo "Installing tools via mise..."
mise trust
mise install --yes

echo "Setup complete."
