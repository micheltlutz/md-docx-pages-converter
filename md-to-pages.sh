#!/bin/bash

set -u

# macOS-only helper:
# 1. Converts Markdown to DOCX using template.docx
# 2. Imports the generated DOCX into Apple Pages
# 3. Saves the result as a .pages document

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PAGES_TEMPLATE_PATH="$SCRIPT_DIR/template.pages"

fail() {
    echo -e "${RED}Error:${NC} $1" >&2
    exit 1
}

if [ "$(uname -s)" != "Darwin" ]; then
    fail "md-to-pages.sh is only supported on macOS."
fi

if ! command -v osascript > /dev/null 2>&1; then
    fail "osascript is required to automate Apple Pages on macOS."
fi

if ! osascript -e 'tell application id "com.apple.Pages" to get version' > /dev/null 2>&1; then
    fail "Apple Pages is not installed or could not be controlled via AppleScript."
fi

if [ $# -eq 0 ]; then
    echo -e "${YELLOW}Usage:${NC} $0 <input.md> [output-dir]"
    echo -e "${YELLOW}Example:${NC} $0 examples/sample.md"
    echo -e "${YELLOW}Example:${NC} $0 examples/sample.md examples/output"
    exit 1
fi

bash "$SCRIPT_DIR/md-to-docx.sh" "$@"

INPUT_ARG="$1"
if [ -f "$INPUT_ARG" ]; then
    RESOLVED_INPUT="$(cd "$(dirname "$INPUT_ARG")" && pwd)/$(basename "$INPUT_ARG")"
elif [ -f "$SCRIPT_DIR/$INPUT_ARG" ]; then
    RESOLVED_INPUT="$(cd "$SCRIPT_DIR/$(dirname "$INPUT_ARG")" && pwd)/$(basename "$INPUT_ARG")"
else
    fail "Input file not found: $INPUT_ARG"
fi

INPUT_DIR="$(dirname "$RESOLVED_INPUT")"
INPUT_BASENAME="$(basename "$RESOLVED_INPUT")"
INPUT_STEM="${INPUT_BASENAME%.*}"

if [ -n "${2:-}" ]; then
    case "$2" in
        /*)
            OUTPUT_DIR="$2"
            ;;
        *)
            OUTPUT_DIR="$(pwd)/$2"
            ;;
    esac
else
    OUTPUT_DIR="$INPUT_DIR"
fi

DOCX_PATH="$OUTPUT_DIR/$INPUT_STEM.docx"
PAGES_PATH="$OUTPUT_DIR/$INPUT_STEM.pages"

[ -f "$DOCX_PATH" ] || fail "Expected DOCX output was not created: $DOCX_PATH"

if [ -e "$PAGES_PATH" ]; then
    rm -rf "$PAGES_PATH"
fi

echo -e "${GREEN}Pages export:${NC} importing DOCX into Apple Pages"
if [ -e "$PAGES_TEMPLATE_PATH" ]; then
    echo -e "${YELLOW}Note:${NC} template.pages is bundled as a starter/reference asset for manual refinements."
fi

if osascript - "$DOCX_PATH" "$PAGES_PATH" <<'EOF'
on run argv
    set docxPath to POSIX file (item 1 of argv)
    set pagesPath to POSIX file (item 2 of argv)

    tell application id "com.apple.Pages"
        activate
        open docxPath
        delay 1
        set importedDoc to front document
        save importedDoc in pagesPath
        close importedDoc saving no
    end tell
end run
EOF
then
    echo -e "${GREEN}Success:${NC} Pages document created successfully."
    echo -e "${GREEN}File:${NC} $PAGES_PATH"
else
    fail "Apple Pages failed while importing the generated DOCX."
fi
