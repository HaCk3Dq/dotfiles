if [[ -z $DISPLAY && $XDG_VTNR == 1 ]]; then
    MOZ_WAKE_LOCK_TYPE=XScreenSaver exec startx
fi
