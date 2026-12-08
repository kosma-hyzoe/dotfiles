 # rotate 90 degrees
ffmpeg -i pt1.mp4 -vf transpose=2 -c:a copy pt1r.mp4

# get/set DND
gsettings set org.gnome.desktop.notifications show-banners false

