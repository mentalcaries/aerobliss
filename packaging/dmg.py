from os.path import basename

app = defines["app"]
format = "UDZO"
files = [app]
symlinks = {"Applications": "/Applications"}
icon = "art/Viewer.icns"
background = "art/installer.png"
window_rect = ((160, 160), (620, 360))
icon_locations = {basename(app): (155, 208), "Applications": (465, 208)}
icon_size = 112
text_size = 14
