#!/bin/bash

set -u

# Convert Markdown to DOCX using the bundled template.docx file.
# Usage: ./md-to-docx.sh <input.md> [output-dir]

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE_PATH="$SCRIPT_DIR/template.docx"

print_usage() {
    echo -e "${YELLOW}Usage:${NC} $0 <input.md> [output-dir]"
    echo -e "${YELLOW}Example:${NC} $0 examples/sample.md"
    echo -e "${YELLOW}Example:${NC} $0 examples/sample.md examples/output"
}

fail() {
    echo -e "${RED}Error:${NC} $1" >&2
    exit 1
}

resolve_input_path() {
    local candidate="$1"

    if [ -f "$candidate" ]; then
        printf '%s\n' "$(cd "$(dirname "$candidate")" && pwd)/$(basename "$candidate")"
        return
    fi

    if [ -f "$SCRIPT_DIR/$candidate" ]; then
        printf '%s\n' "$(cd "$SCRIPT_DIR/$(dirname "$candidate")" && pwd)/$(basename "$candidate")"
        return
    fi

    return 1
}

resolve_output_dir() {
    local candidate="$1"

    if [ -z "$candidate" ]; then
        printf '%s\n' ""
        return
    fi

    case "$candidate" in
        /*)
            printf '%s\n' "$candidate"
            ;;
        *)
            printf '%s\n' "$(pwd)/$candidate"
            ;;
    esac
}

if [ $# -eq 0 ]; then
    print_usage
    exit 1
fi

if ! command -v pandoc > /dev/null 2>&1; then
    fail "Pandoc is not installed or not available in PATH."
fi

if [ ! -f "$TEMPLATE_PATH" ]; then
    fail "template.docx was not found next to the script: $TEMPLATE_PATH"
fi

INPUT_FILE="$(resolve_input_path "$1")" || fail "Input file not found: $1"
INPUT_DIR="$(dirname "$INPUT_FILE")"
INPUT_BASENAME="$(basename "$INPUT_FILE")"
INPUT_STEM="${INPUT_BASENAME%.*}"

if [ -n "${2:-}" ]; then
    OUTPUT_DIR="$(resolve_output_dir "$2")"
else
    OUTPUT_DIR="$INPUT_DIR"
fi

mkdir -p "$OUTPUT_DIR" || fail "Could not create output directory: $OUTPUT_DIR"

OUTPUT_FILE="$OUTPUT_DIR/$INPUT_STEM.docx"

echo -e "${GREEN}Converting:${NC} $INPUT_BASENAME"
echo -e "${GREEN}Template:${NC} $(basename "$TEMPLATE_PATH")"
echo -e "${GREEN}Output:${NC} $OUTPUT_FILE"

if (
    cd "$INPUT_DIR" && pandoc -f markdown -t docx \
        --reference-doc="$TEMPLATE_PATH" \
        -o "$OUTPUT_FILE" \
        "$INPUT_BASENAME"
); then
    echo -e "${GREEN}Success:${NC} DOCX created successfully."
    echo -e "${GREEN}File:${NC} $OUTPUT_FILE"
else
    fail "Pandoc failed while generating the DOCX file."
fi
