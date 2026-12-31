from os.path import basename

app = defines["app"]
format = "UDZO"
files = [app]
symlinks = {"Applications": "/Applications"}
icon = "art/Viewer.icns"
background = "art/installer.png"
window_rect = ((160, 160), (540, 358))
icon_locations = {basename(app): (135, 171), "Applications": (405, 171)}
icon_size = 104
text_size = 14
