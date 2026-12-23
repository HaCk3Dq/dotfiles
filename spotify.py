#!/usr/bin/env python
import dbus

MAX_LENGTH = 35

try:
    session_bus = dbus.SessionBus()
    spotify_bus = session_bus.get_object(
        "org.mpris.MediaPlayer2.spotify", "/org/mpris/MediaPlayer2"
    )
    spotify_properties = dbus.Interface(spotify_bus, "org.freedesktop.DBus.Properties")
    metadata = spotify_properties.Get("org.mpris.MediaPlayer2.Player", "Metadata")

except dbus.exceptions.DBusException:
    print()
else:
    artists = metadata.get("xesam:artist", [])
    artist = artists[0] if artists else ""
    song = metadata.get("xesam:title", "")
    album = metadata.get("xesam:album", "")

    if not artist and not song and not album:
        print()
    else:
        label = f"{artist}: {song}"
        print(label[:MAX_LENGTH] + "…" if len(label) > MAX_LENGTH else label)
