#!/bin/bash
set -e

EXPORT_DIR="./where-2025-took-me-export"

echo "Preparing export to: $EXPORT_DIR"
rm -rf "$EXPORT_DIR"
mkdir -p "$EXPORT_DIR"

echo "Copying frontend source..."
cp -r client "$EXPORT_DIR/client"

echo "Copying config files from export-ready/..."
cp export-ready/package.json "$EXPORT_DIR/package.json"
cp export-ready/vite.config.ts "$EXPORT_DIR/vite.config.ts"
cp export-ready/tsconfig.json "$EXPORT_DIR/tsconfig.json"
cp export-ready/tailwind.config.ts "$EXPORT_DIR/tailwind.config.ts"
cp postcss.config.js "$EXPORT_DIR/postcss.config.js"

echo ""
echo "Export complete!"
echo ""
echo "Final structure:"
find "$EXPORT_DIR" -maxdepth 3 -not -path '*/assets/*' | sort
echo "  ... + $(ls "$EXPORT_DIR/client/public/assets/" | wc -l) asset files in client/public/assets/"
echo ""
echo "Next steps:"
echo "  cd $EXPORT_DIR"
echo "  npm install"
echo "  npm run build    # builds to dist/"
echo "  npm run preview  # preview locally"
echo ""
echo "Deploy to Vercel: push to GitHub, import, set output dir to 'dist'"
echo "Deploy to Netlify: push to GitHub, import, set publish dir to 'dist'"
