# mmd2pdf

Convert Markdown with Mermaid diagrams to PDF.

Renders `\`\`\`mermaid` code blocks as images and produces a clean PDF using pandoc and wkhtmltopdf.

## Install

### Homebrew (recommended)

```bash
brew tap matthiasdm/homebrew-mmd2pdf
brew install mmd2pdf
```

### Manual

```bash
git clone https://github.com/matthiasdm/homebrew-mmd2pdf.git
cd homebrew-mmd2pdf
make install
```

### Dependencies

| Tool | Purpose | Install |
|------|---------|---------|
| pandoc | Document converter | `brew install pandoc` |
| wkhtmltopdf | HTML-to-PDF engine | `brew install wkhtmltopdf` |
| mmdc | Mermaid diagram renderer | `npm i -g @mermaid-js/mermaid-cli` |

Run `mmd2pdf --check-deps` to verify your setup.

## Usage

```bash
mmd2pdf document.md                    # Creates document.pdf
mmd2pdf document.md output.pdf         # Specify output
mmd2pdf -o output.pdf document.md      # Output flag
mmd2pdf -t dark design.md              # Dark mermaid theme
mmd2pdf -s 3 report.md                 # 3x diagram scale
mmd2pdf --open report.md               # Open PDF after creation
cat notes.md | mmd2pdf -o notes.pdf    # From stdin
```

## Options

```
-o, --output <file>     Output PDF file (default: <input>.pdf)
-t, --theme <name>      Mermaid theme: default, dark, forest, neutral
-s, --scale <n>         Diagram scale factor (default: 2)
    --open              Open PDF after generation
    --check-deps        Check if all dependencies are installed
-h, --help              Show help
-v, --version           Show version
```

## How it works

1. Scans the Markdown file for `\`\`\`mermaid` code blocks
2. Renders each diagram to a high-resolution PNG using `mmdc`
3. Replaces the code blocks with image references
4. Converts the processed Markdown to PDF via `pandoc` + `wkhtmltopdf`

## License

MIT
