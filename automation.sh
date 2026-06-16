#!/bin/bash 

WATCH_DIR="/data/data/com.termux/files/home/storage/downloads"

inotifywait -m -e create "$WATCH_DIR" | while read path action file; do
    case "$file" in
        *.apk)
            mv "$WATCH_DIR/$file" "$WATCH_DIR/apk/"
            ;;
        *.pdf)
            mv "$WATCH_DIR/$file" "$WATCH_DIR/pdf/"
            ;;
        *.doc|*.docx)
            mv "$WATCH_DIR/$file" "$WATCH_DIR/doc/"
            ;;
    esac
done
