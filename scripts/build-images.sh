#!/usr/bin/env bash
# Regenerate optimized site images from master originals in assets/img-src/.
# Usage: ./scripts/build-images.sh
# Requires: macOS `sips` (built-in). Optional: `cwebp` for WebP siblings.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SRC_DIR="$ROOT/assets/img-src"
OUT_DIR="$ROOT/assets/img"
mkdir -p "$OUT_DIR"

build_portrait_4x5() {
  local name="$1"
  local src="$SRC_DIR/$name.jpg"
  if [[ ! -f "$src" ]]; then
    echo "Skipping $name (no master at $src)"
    return 0
  fi

  local w h
  w=$(sips -g pixelWidth "$src" | awk '/pixelWidth/ {print $2}')
  h=$(sips -g pixelHeight "$src" | awk '/pixelHeight/ {print $2}')
  echo "Building 4:5 portrait '$name' from ${w}x${h} master..."

  # Compute largest exact 4:5 crop from master (biasing top for headroom)
  local crop_w crop_h offset_y offset_x
  if (( w * 5 > h * 4 )); then
    crop_h=$h
    crop_w=$(( h * 4 / 5 ))
    offset_y=0
    offset_x=$(( (w - crop_w) / 2 ))
  else
    crop_w=$w
    crop_h=$(( w * 5 / 4 ))
    offset_x=0
    offset_y=$(( (h - crop_h) / 5 ))
  fi

  local tmp
  tmp=$(mktemp -t "${name}_master.XXXXXX.jpg")
  trap 'rm -f "$tmp"' RETURN

  if (( crop_w != w || crop_h != h )); then
    sips --cropOffset "$offset_y" "$offset_x" -c "$crop_h" "$crop_w" "$src" --out "$tmp" >/dev/null
  else
    cp "$src" "$tmp"
  fi

  # Main hero output (cap at 1200x1500; never upscale beyond master)
  local main_w=1200
  if (( crop_w < main_w )); then
    main_w=$crop_w
  fi
  local main_h=$(( main_w * 5 / 4 ))
  sips -z "$main_h" "$main_w" -s format jpeg -s formatOptions 82 "$tmp" --out "$OUT_DIR/${name}.jpg" >/dev/null

  # Responsive mobile/tablet variants (never upscale)
  for target_w in 640 480; do
    if (( crop_w >= target_w )); then
      local target_h=$(( target_w * 5 / 4 ))
      sips -z "$target_h" "$target_w" -s format jpeg -s formatOptions 80 "$tmp" --out "$OUT_DIR/${name}-${target_w}.jpg" >/dev/null
    fi
  done

  # 1200x630 Open Graph / Twitter social share image (portrait centered on site cream #F7F4EE, no head/chin crop)
  local og_tmp
  og_tmp=$(mktemp -t "${name}_og.XXXXXX.jpg")
  local og_h=630
  local og_inner_w=$(( og_h * 4 / 5 ))
  sips -z "$og_h" "$og_inner_w" "$tmp" --out "$og_tmp" >/dev/null
  sips -p 630 1200 --padColor F7F4EE -s format jpeg -s formatOptions 82 "$og_tmp" --out "$OUT_DIR/${name}-og.jpg" >/dev/null
  rm -f "$og_tmp"

  # Print output dimensions and sizes
  for out in "$OUT_DIR/${name}.jpg" "$OUT_DIR/${name}-640.jpg" "$OUT_DIR/${name}-480.jpg" "$OUT_DIR/${name}-og.jpg"; do
    if [[ -f "$out" ]]; then
      local ow oh sz
      ow=$(sips -g pixelWidth "$out" | awk '/pixelWidth/ {print $2}')
      oh=$(sips -g pixelHeight "$out" | awk '/pixelHeight/ {print $2}')
      sz=$(wc -c < "$out" | tr -d ' ')
      printf "  %-32s %4sx%-4s  %6d bytes\n" "$(basename "$out")" "$ow" "$oh" "$sz"
    fi
  done
}

build_portrait_4x5 "james-allen"
echo "Done."
