#!/bin/bash
# Kevak Properties — Build ZIP for Client Delivery
# Usage: bash build-zip.sh
# Output: kevak-properties-website.zip

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
OUTPUT_NAME="kevak-properties-website"
OUTPUT_PATH="$(dirname "$SCRIPT_DIR")/${OUTPUT_NAME}.zip"

echo ""
echo "  ╔═══════════════════════════════════════╗"
echo "  ║   KEVAK PROPERTIES — Build ZIP Tool   ║"
echo "  ╚═══════════════════════════════════════╝"
echo ""
echo "  Source: $SCRIPT_DIR"
echo "  Output: $OUTPUT_PATH"
echo ""

# Remove existing zip if present
if [ -f "$OUTPUT_PATH" ]; then
  echo "  ⚠  Removing existing zip..."
  rm "$OUTPUT_PATH"
fi

# Package the site
echo "  📦 Packaging files..."
cd "$(dirname "$SCRIPT_DIR")"
zip -r "${OUTPUT_NAME}.zip" kevak-platform/ \
  --exclude "*/.*" \
  --exclude "*/.DS_Store" \
  --exclude "*/Thumbs.db" \
  --exclude "*/__MACOSX/*" \
  -q

FILE_SIZE=$(du -sh "${OUTPUT_NAME}.zip" | cut -f1)

echo ""
echo "  ✅ Done! ZIP created successfully."
echo ""
echo "  File : ${OUTPUT_NAME}.zip"
echo "  Size : $FILE_SIZE"
echo ""
echo "  Contents:"
echo "  ├── index.html"
echo "  ├── styles.css"
echo "  ├── projects/"
echo "  │   ├── golden-mansion.html"
echo "  │   ├── marina-bay-phase-3.html"
echo "  │   └── mogotio-oasis.html"
echo "  ├── units/"
echo "  │   ├── golden-mansion-units.html"
echo "  │   ├── marina-units.html"
echo "  │   └── mogotio-units.html"
echo "  ├── pricing/"
echo "  │   ├── golden-mansion-pricing.html"
echo "  │   ├── marina-pricing.html"
echo "  │   └── mogotio-pricing.html"
echo "  ├── assets/"
echo "  │   ├── images/ (add property photos here)"
echo "  │   ├── videos/"
echo "  │   └── icons/"
echo "  └── README.md"
echo ""
echo "  📱 Remember to update WhatsApp number:"
echo "     Find:    254700000000"
echo "     Replace: your actual number"
echo ""
