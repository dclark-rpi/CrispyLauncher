#!/bin/bash

# Get Directory gogextract is running from.
SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

# Define gog directories for extracting game data
GOG_DOOM_DIR="$HOME/Games/gog/id"
GOG_HH_DIR="$HOME/Games/gog/raven"
GOG_SVE_DIR="$HOME/Games/gog/rogue"

# Define gog executable name
GOG_DOOM_GAME="*doom_plus_doom_ii*.exe"
GOG_HH_GAME="*heretic_plus_hexen*.exe"
GOG_SVE_GAME="*strife_veteran_edition*.exe"

clear

# ==========================================
#         GOG Doom + Doom 2 Extractor
# ==========================================
# Check to see if gog doom + doom 2 setup file is in the same directory as gogextract.sh
if [ -e $SCRIPT_DIR/$GOG_DOOM_GAME ]
then
	# Check if game directory is empty, if it doesn't exist then create one
	if [ -d "$GOG_DOOM_DIR" ]
	then
		echo -e "GOG Game Extractor\n"
		# Test if directory is empty
		if [ -z "$( ls -A "$GOG_DOOM_DIR" )" ];
		then
			innoextract -g -m -d $GOG_DOOM_DIR $GOG_DOOM_GAME
			clear
		else
			clear
		fi
	else
		echo -e "GOG Game Extractor\n"
		mkdir -p "$GOG_DOOM_DIR"

		# Extract game data to game directory 'id'
		innoextract -g -m -d $GOG_DOOM_DIR $GOG_DOOM_GAME
		clear
	fi
else
	clear
	#echo "$GOG_DOOM_GAME doesn't exist\n"
fi

# ==========================================
#        GOG Heretic + Hexen Extractor
# ==========================================
# Check to see if gog heretic + hexen setup file is in the same directory as gogextract.sh
if [ -e $SCRIPT_DIR/$GOG_HH_GAME ]
then
	# Check if game directory is empty, if it doesn't exist then create one
	if [ -d "$GOG_HH_DIR" ]
	then
		echo -e "GOG Game Extractor\n"
		# Test if directory is empty
		if [ -z "$( ls -A "$GOG_HH_DIR" )" ];
		then
			innoextract -g -m -d $GOG_HH_DIR $GOG_HH_GAME
			clear
		else
			clear
		fi
	else
		echo -e "GOG Game Extractor\n"
		mkdir -p "$GOG_HH_DIR"

		# Extract game data to game directory 'raven'
		innoextract -g -m -d $GOG_HH_DIR $GOG_HH_GAME
		clear
	fi
else
	clear
	#echo "$GOG_HH_GAME doesn't exist\n"
fi

# ==========================================
#    GOG Strife Veteran Edition Extractor
# ==========================================
# Check to see if gog strife veteran edition setup file is in the same directory as gogextract.sh
if [ -e $SCRIPT_DIR/$GOG_SVE_GAME ]
then
	# Check if game directory is empty, if it doesn't exist then create one
	if [ -d "$GOG_SVE_DIR" ]
	then
		echo -e "GOG Game Extractor\n"
		# Test if directory is empty
		if [ -z "$( ls -A "$GOG_SVE_DIR" )" ];
		then
			innoextract -g -m -d $GOG_SVE_DIR $GOG_SVE_GAME
			clear
		else
			clear
		fi
	else
		echo -e "GOG Game Extractor\n"
		mkdir -p "$GOG_SVE_DIR"

		# Extract game data to game directory 'rogue'
		innoextract -g -m -d $GOG_SVE_DIR $GOG_SVE_GAME
		clear
	fi
else
	clear
	#echo "$GOG_SVE_GAME doesn't exist\n"
fi
