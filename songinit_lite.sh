#!/bin/bash

# Paths
CDLC_DIR="/home/hrp/.local/share/Steam/steamapps/common/Rocksmith2014/dlc/cdlc/"
GAME_DIR="/home/hrp/.local/share/Steam/steamapps/common/Rocksmith2014/"
FILENAME="_SONGINIT.txt"

FILE_IN_CDLC="$CDLC_DIR/$FILENAME"
FILE_IN_GAME="$GAME_DIR/$FILENAME"

# Toggle: if in cdlc → move to game, if in game → move to cdlc
if [ -f "$FILE_IN_CDLC" ]; then
    mv "$FILE_IN_CDLC" "$GAME_DIR/"
    echo "Moved $FILENAME: cdlc/ → game/  (auto detection triggered)"
elif [ -f "$FILE_IN_GAME" ]; then
    mv "$FILE_IN_GAME" "$CDLC_DIR/"
    echo "Moved $FILENAME: game/ → cdlc/  (auto detection triggered)"
else
    echo "Error: $FILENAME not found in either directory!" >&2
    echo "Checked: $CDLC_DIR" >&2
    echo "Checked: $GAME_DIR" >&2
    exit 1
fi
