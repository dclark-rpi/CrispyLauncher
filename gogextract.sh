#!/bin/bash

# Define gog directories for extracting game data
GOG_DOOM_DIR="$HOME/Games/gog/id"
GOG_HH_DIR="$HOME/Games/gog/raven"

# Define gog executable name
GOG_DOOM_GAME="setup_doom_plus_doom_ii*.exe"
GOG_HH_GAME="setup_heretic_plus_hexen*.exe"

# Create local directories if they do not exist
mkdir -p "$GOG_DOOM_DIR"
mkdir -p "$GOG_HH_DIR"
clear

echo -e "GOG Game Extractor\n"

# ==========================================
#         GOG Doom + Doom 2 Extractor
# ==========================================

# Extract game data to game directory 'id'
innoextract -g -m -d $GOG_DOOM_DIR $GOG_DOOM_GAME
echo -e "\n\n"

# ==========================================
#         GOG Heretic + Hexen Extractor
# ==========================================

# Extract game data to game directory 'id'
innoextract -g -m -d $GOG_HH_DIR $GOG_HH_GAME
clear
