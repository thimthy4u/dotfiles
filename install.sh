#!/bin/bash

# Copy theme to Oh My Bash
cp -r oh-my-bash/themes/thim ~/.oh-my-bash/themes/

# Backup existing .bashrc
cp ~/.bashrc ~/.bashrc.backup

# Copy new .bashrc
cp bashrc ~/.bashrc

# Reload
source ~/.bashrc

echo "✓ Setup complete!"
