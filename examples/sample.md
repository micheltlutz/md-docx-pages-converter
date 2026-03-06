# Sample Conversion Document

This file is included as a quick-start example for the conversion scripts.

## Why this example exists

Use this document to validate:

- heading styles
- lists
- tables
- code blocks
- page breaks
- output generation to `.docx`, `.pages`, and `.pdf`

## Checklist

1. Install Pandoc.
2. Run one of the conversion scripts.
3. Review the generated document.
4. Adjust the template if you want a different visual style.

## Simple table

| Item | Status | Notes |
| --- | --- | --- |
| DOCX | Ready | Uses `template.docx` automatically |
| Pages | macOS only | Exported through Apple Pages |
| PDF | Optional | Page breaks may need manual refinement |

## Code sample

```bash
./md-to-docx.sh examples/sample.md examples/output
```

## Notes for PDF output

Direct PDF export is supported by Pandoc, but some layouts benefit from manual page-break adjustments after review.

\newpage

## Second page

This section exists to help verify pagination, section spacing, and how the templates behave when the document spans more than one page.
