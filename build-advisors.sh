#!/bin/bash

# ============================================
#   Cheeks for Geeks — Build All Advisors
# ============================================

echo ""
echo "  💬 Cheeks for Geeks — Building advisor models..."
echo ""

# Make sure ollama is running
if ! pgrep -x "ollama" > /dev/null; then
  echo "  ⚠  Ollama is not running. Start it first with:"
  echo "     OLLAMA_ORIGINS=* ollama serve"
  echo ""
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

build_model() {
  local name=$1
  local file=$2
  echo "  ⏳ Building $name..."
  ollama create "$name" -f "$SCRIPT_DIR/$file"
  if [ $? -eq 0 ]; then
    echo "  ✅ $name ready"
  else
    echo "  ❌ $name failed — make sure the base model is downloaded"
  fi
  echo ""
}

build_model "smooth-steve"  "Modelfile.smooth-steve"
build_model "data-diane"    "Modelfile.data-diane"
build_model "hype-harold"   "Modelfile.hype-harold"
build_model "nerd-nicole"   "Modelfile.nerd-nicole"
build_model "roast-master"  "Modelfile.roast-master"

echo "  🎉 All done! Open cheeks-for-geeks.html in your browser."
echo "  Then go to Settings → Custom model and type any advisor name:"
echo ""
echo "     smooth-steve"
echo "     data-diane"
echo "     hype-harold"
echo "     nerd-nicole"
echo "     roast-master"
echo ""
