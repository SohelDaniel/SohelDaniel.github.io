#!/bin/sh
# Copies project screenshots/clips into the site and re-encodes the clips for the web.
# Re-run after re-rendering anything in the source projects:  pnpm media
set -e
cd "$(dirname "$0")/.."

VR="$HOME/code/sarah's video player/docs/images"
SR="$HOME/code/softrasterizer/docs"
IMG=src/assets/projects
MEDIA=public/media
mkdir -p "$IMG" "$MEDIA"

for f in showcase-hd math-3 transform-hd smooth-shading labels-8 graph-8 \
         scene3-naive scene3-greedy scene3-refined scene3-framed aa-off-zoom aa-on-zoom; do
	cp "$VR/$f.png" "$IMG/vr-$f.png"
done
cp "$SR/render.png" "$IMG/sr-render.png"
cp "$SR/depth.png"  "$IMG/sr-depth.png"

# hero clip: 720p, no audio, small enough to autoplay
clip() { # $1 = source mp4, $2 = output name
	ffmpeg -v error -y -i "$1" -an -vf "scale=1280:-2,fps=30" -c:v libvpx-vp9 -b:v 0 -crf 40 -row-mt 1 "$MEDIA/$2.webm"
	ffmpeg -v error -y -i "$1" -an -vf "scale=1280:-2,fps=30" -c:v libx264 -preset slow -crf 28 -pix_fmt yuv420p -movflags +faststart "$MEDIA/$2.mp4"
	ffmpeg -v error -y -ss 18 -i "$1" -frames:v 1 -vf "scale=1280:-2" -q:v 4 "$MEDIA/$2-poster.jpg"
}
clip "$HOME/Desktop/showcase-hd.mp4" showcase

# Dan: its clip and pictures are recorded by the engine itself from the repository's example scripts, in the look
# a new install wears. Needs a built ./tutor in a checkout of github.com/SohelDaniel/dan (DAN_REPO says where).
# The picture of the whole window (dan-app.png) is taken from the app by hand and is not remade here.
DAN="${DAN_REPO:-$HOME/code/dan}"
if [ -x "$DAN/tutor" ]; then
	REC=$(mktemp -d)
	rec() { (cd "$DAN" && ./tutor "scripts/$1.dan" --mute --theme folio:day --record "$REC/$1.mp4" >/dev/null 2>&1); }
	still() { ffmpeg -v error -y -ss "$2" -i "$REC/$1.mp4" -frames:v 1 "$IMG/dan-$1.png"; } # $1 = script, $2 = second
	for f in derivative backprop descent energy integral histogram space-saddle; do rec "$f"; done
	still derivative 4; still backprop 15.8; still descent 23.4; still energy 11; still integral 16.6; still histogram 9.4; still space-saddle 13.1
	# the frame is 1280x830 (a caption band under the picture): fitted into 16:9 on the paper's own colour
	FIT="scale=-2:720,pad=1280:720:(ow-iw)/2:0:color=0xF4EFE4"
	ffmpeg -v error -y -i "$REC/derivative.mp4" -an -vf "$FIT,fps=30" -c:v libvpx-vp9 -b:v 0 -crf 40 -row-mt 1 "$MEDIA/dan.webm"
	ffmpeg -v error -y -i "$REC/derivative.mp4" -an -vf "$FIT,fps=30" -c:v libx264 -preset slow -crf 28 -pix_fmt yuv420p -movflags +faststart "$MEDIA/dan.mp4"
	ffmpeg -v error -y -ss 4 -i "$REC/derivative.mp4" -frames:v 1 -vf "$FIT" -q:v 4 "$MEDIA/dan-poster.jpg"
	rm -rf "$REC"
fi

ls -lh "$MEDIA"
