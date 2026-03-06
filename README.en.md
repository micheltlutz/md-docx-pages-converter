# Markdown to DOCX / Pages Tool

This project is a starter kit for converting Markdown files into `.docx` with Pandoc and, on macOS, generating a `.pages` file through Apple Pages.

Use [`README.md`](./README.md) as the quick onboarding guide. This file contains the detailed setup, usage, and troubleshooting notes in English.

## Included Files

- `md-to-docx.sh`: Bash script for macOS/Linux
- `md-to-docx.ps1`: PowerShell script for Windows
- `md-to-pages.sh`: macOS-only helper for `.pages` generation
- `template.docx`: Pandoc reference template
- `template.pages`: Apple Pages starter/reference file
- `examples/sample.md`: example Markdown input

## Install Pandoc

Official reference:

- [Pandoc - Installing pandoc](https://pandoc.org/installing.html)

Common options:

### macOS

```bash
brew install pandoc
```

### Windows

```powershell
winget install --source winget --exact --id JohnMacFarlane.Pandoc
```

### Linux

Use your distribution package manager or follow the official Pandoc installation page.

Validate the installation:

```bash
pandoc --version
```

## Project Structure

```text
.
|-- README.md
|-- README.pt-BR.md
|-- README.en.md
|-- md-to-docx.sh
|-- md-to-docx.ps1
|-- md-to-pages.sh
|-- template.docx
|-- template.pages
`-- examples/
    |-- README.md
    |-- sample.md
    `-- output/
```

## Usage on macOS/Linux

Make the shell scripts executable:

```bash
chmod +x ./md-to-docx.sh ./md-to-pages.sh
```

Generate `.docx`:

```bash
./md-to-docx.sh examples/sample.md examples/output
```

Generate `.pages` on macOS:

```bash
./md-to-pages.sh examples/sample.md examples/output
```

## Usage on Windows

Generate `.docx` with PowerShell:

```powershell
.\md-to-docx.ps1 .\examples\sample.md .\examples\output
```

If script execution is blocked, run:

```powershell
powershell -ExecutionPolicy Bypass -File .\md-to-docx.ps1 .\examples\sample.md .\examples\output
```

## How Templates Are Used

### `template.docx`

This file is applied automatically through Pandoc's `--reference-doc`, so heading styles, tables, lists, and default typography can be controlled from a single place.

### `template.pages`

This file is included as a Pages starter/reference asset. The automated `.pages` flow uses Apple Pages to import the generated `.docx` file and save it as `.pages`.

Important:

- Pages does not provide a direct equivalent to Pandoc's `reference-doc` for external `.pages` files
- because of that, `template.pages` should be treated as a starter/reference document for final visual refinements inside Pages

## Direct PDF Export

You can export directly to PDF with Pandoc:

```bash
pandoc examples/sample.md -o examples/output/sample.pdf
```

Pandoc usually relies on a PDF engine such as LaTeX for PDF generation, so you may need to install an additional PDF toolchain depending on your environment.

Depending on the installed PDF engine and the document layout, manual page-break adjustments may still be required for a cleaner final result. This is common in longer documents, tables, or image-heavy reports.

## Included Example

The file `examples/sample.md` is meant to give you a quick starting point. It includes common content blocks such as:

- headings
- lists
- tables
- code block
- page break

Treat it as an example starter and adapt it freely to your own workflow.

## Troubleshooting

### `pandoc` not found

- confirm the installation with `pandoc --version`
- restart the terminal if needed
- verify that the binary is available in `PATH`

### `template.docx` not found

- make sure `template.docx` is stored next to the scripts

### PowerShell script error

- try running with `ExecutionPolicy Bypass`
- verify the `.md` input path

### Pages error

- the `.pages` flow is macOS-only
- make sure Apple Pages is installed
- if the imported file needs visual cleanup, finish the layout manually in Pages using `template.pages` as reference
