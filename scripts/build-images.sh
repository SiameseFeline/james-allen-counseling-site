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
  local src=""
  for ext in png jpg jpeg tif tiff; do
    if [[ -f "$SRC_DIR/$name.$ext" ]]; then
      src="$SRC_DIR/$name.$ext"
      break
    fi
  done
  if [[ -z "$src" ]]; then
    echo "Skipping $name (no master found at $SRC_DIR/$name.{png,jpg,jpeg,tif,tiff})"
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
  tmp=$(mktemp -t "${name}_master")
  mv "$tmp" "${tmp}.png"
  tmp="${tmp}.png"
  trap 'rm -f "$tmp"' RETURN

  if (( crop_w != w || crop_h != h )); then
    sips --cropOffset "$offset_y" "$offset_x" -c "$crop_h" "$crop_w" -s format png "$src" --out "$tmp" >/dev/null
  else
    sips -s format png "$src" --out "$tmp" >/dev/null
  fi

  # Main hero output (cap at 1200x1500; never upscale beyond master)
  local main_w=1200
  if (( crop_w < main_w )); then
    main_w=$crop_w
  fi
  local main_h=$(( main_w * 5 / 4 ))
  sips -z "$main_h" "$main_w" -s format jpeg -s formatOptions 72 "$tmp" --out "$OUT_DIR/${name}.jpg" >/dev/null

  # Responsive mobile/tablet variants (never upscale)
  for target_w in 960 640 480; do
    if (( crop_w >= target_w )); then
      local target_h=$(( target_w * 5 / 4 ))
      sips -z "$target_h" "$target_w" -s format jpeg -s formatOptions 74 "$tmp" --out "$OUT_DIR/${name}-${target_w}.jpg" >/dev/null
    fi
  done

  # 1200x630 Open Graph / Twitter social share image (portrait centered on site cream #F7F4EE, no head/chin crop)
  local og_tmp og_padded
  og_tmp=$(mktemp -t "${name}_og")
  mv "$og_tmp" "${og_tmp}.png"
  og_tmp="${og_tmp}.png"
  og_padded="${og_tmp%.png}_pad.png"
  local og_h=630
  local og_inner_w=$(( og_h * 4 / 5 ))
  sips -z "$og_h" "$og_inner_w" -s format png "$tmp" --out "$og_tmp" >/dev/null
  sips -p 630 1200 --padColor F7F4EE "$og_tmp" --out "$og_padded" >/dev/null
  sips -s format jpeg -s formatOptions 78 "$og_padded" --out "$OUT_DIR/${name}-og.jpg" >/dev/null
  rm -f "$og_tmp" "$og_padded"

  # Print output dimensions and sizes
  for out in "$OUT_DIR/${name}.jpg" "$OUT_DIR/${name}-960.jpg" "$OUT_DIR/${name}-640.jpg" "$OUT_DIR/${name}-480.jpg" "$OUT_DIR/${name}-og.jpg"; do
    if [[ -f "$out" ]]; then
      local ow oh sz
      ow=$(sips -g pixelWidth "$out" | awk '/pixelWidth/ {print $2}')
      oh=$(sips -g pixelHeight "$out" | awk '/pixelHeight/ {print $2}')
      sz=$(wc -c < "$out" | tr -d ' ')
      printf "  %-32s %4sx%-4s  %6d bytes\n" "$(basename "$out")" "$ow" "$oh" "$sz"
    fi
  done
}

build_responsive_variants() {
  local name="$1"
  local src=""
  for ext in png jpg jpeg tif tiff; do
    if [[ -f "$SRC_DIR/$name.$ext" ]]; then
      src="$SRC_DIR/$name.$ext"
      break
    fi
  done
  if [[ -z "$src" && -f "$OUT_DIR/$name.jpg" ]]; then
    src="$OUT_DIR/$name.jpg"
  fi
  if [[ -z "$src" ]]; then
    echo "Skipping $name (no source found)"
    return 0
  fi

  local w h
  w=$(sips -g pixelWidth "$src" | awk '/pixelWidth/ {print $2}')
  h=$(sips -g pixelHeight "$src" | awk '/pixelHeight/ {print $2}')
  echo "Building responsive variants for '$name' from ${w}x${h}..."

  for target_w in 640 480; do
    if (( w > target_w )); then
      sips --resampleWidth "$target_w" -s format jpeg -s formatOptions 74 "$src" --out "$OUT_DIR/${name}-${target_w}.jpg" >/dev/null
      local ow oh sz
      ow=$(sips -g pixelWidth "$OUT_DIR/${name}-${target_w}.jpg" | awk '/pixelWidth/ {print $2}')
      oh=$(sips -g pixelHeight "$OUT_DIR/${name}-${target_w}.jpg" | awk '/pixelHeight/ {print $2}')
      sz=$(wc -c < "$OUT_DIR/${name}-${target_w}.jpg" | tr -d ' ')
      printf "  %-32s %4sx%-4s  %6d bytes\n" "${name}-${target_w}.jpg" "$ow" "$oh" "$sz"
    fi
  done
}

build_portrait_4x5 "james-allen"
build_responsive_variants "couple-counseling"
build_responsive_variants "family-counseling"
build_responsive_variants "counselor-listening"
build_responsive_variants "pines-woodlands"
echo "Done."
