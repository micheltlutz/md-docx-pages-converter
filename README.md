# Markdown to DOCX / Pages Starter

Starter kit to convert Markdown files into `.docx` with Pandoc, plus an optional `.pages` export flow on macOS.

Este `README` e um guia rapido para primeiro uso. A documentacao detalhada esta disponivel em:

- [Portuguese (Brazil)](./README.pt-BR.md)
- [English](./README.en.md)
- [MIT License](./LICENSE)

## Included Files

- `md-to-docx.sh`: Bash script for macOS/Linux
- `md-to-docx.ps1`: PowerShell script for Windows
- `md-to-pages.sh`: macOS-only helper that imports the generated `.docx` into Apple Pages and saves a `.pages` file
- `template.docx`: Word reference template used by Pandoc
- `template.pages`: Apple Pages starter asset for manual refinement/reference
- `examples/sample.md`: example Markdown file

## Quick Start

### 1. Install Pandoc

Follow the official installation guide:

- [Pandoc - Installing pandoc](https://pandoc.org/installing.html)

Common options:

- macOS: `brew install pandoc`
- Windows: `winget install --source winget --exact --id JohnMacFarlane.Pandoc`

Check the installation:

```bash
pandoc --version
```

### 2. Convert Markdown to DOCX

macOS/Linux:

```bash
chmod +x ./md-to-docx.sh ./md-to-pages.sh
./md-to-docx.sh examples/sample.md examples/output
```

Windows PowerShell:

```powershell
.\md-to-docx.ps1 .\examples\sample.md .\examples\output
```

### 3. Export to Pages on macOS

```bash
./md-to-pages.sh examples/sample.md examples/output
```

This flow is macOS-only. It first creates a `.docx` with `template.docx`, then imports that file into Apple Pages and saves a `.pages` document.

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

## How Templates Are Used

- `template.docx` is applied automatically by Pandoc during `.docx` generation.
- `template.pages` is included as a starter/reference asset for Apple Pages workflows.
- Apple Pages automation does not provide a Pandoc-style `reference-doc` equivalent for external `.pages` files, so final layout adjustments in Pages may still be necessary.

## PDF Export

Direct export to PDF is possible with Pandoc, for example:

```bash
pandoc examples/sample.md -o examples/output/sample.pdf
```

Pandoc usually relies on a PDF engine such as LaTeX for PDF generation, so you may need to install an additional PDF toolchain depending on your system.

Depending on your PDF engine and document layout, you may need manual page-break adjustments to achieve the final formatting you want. This is especially common in longer reports or documents with tables, images, and tight pagination requirements.

## Notes

- This repository is meant to be a practical example/starter. Adapt the scripts, templates, and examples to your own project.
- Relative paths in the Markdown file, such as images, are resolved from the Markdown file directory during conversion.
- If PowerShell blocks script execution on Windows, see the troubleshooting section in `README.en.md` or `README.pt-BR.md`.

