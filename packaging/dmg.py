from os.path import basename

app = defines["app"]
format = "UDZO"
files = [app]
icon = "art/Viewer.icns"
background = "art/installer.png"
window_rect = ((160, 160), (540, 358))
icon_locations = {basename(app): (270, 133)}
icon_size = 104
text_size = 14
