class Mmd2pdf < Formula
  desc "Convert Markdown with Mermaid diagrams to PDF"
  homepage "https://github.com/matthiasdm/homebrew-mmd2pdf"
  url "https://github.com/matthiasdm/homebrew-mmd2pdf/archive/refs/tags/v1.0.0.tar.gz"
  # sha256 "UPDATE_WITH_ACTUAL_SHA256"
  license "MIT"

  depends_on "pandoc"
  depends_on "wkhtmltopdf"

  def install
    bin.install "bin/mmd2pdf"
  end

  def caveats
    <<~EOS
      mmd2pdf also requires the Mermaid CLI for rendering diagrams:
        npm install -g @mermaid-js/mermaid-cli

      Without it, mmd2pdf will still convert Markdown to PDF but
      Mermaid diagram blocks will be omitted.
    EOS
  end

  test do
    (testpath/"test.md").write("# Hello\n\nWorld\n")
    system bin/"mmd2pdf", testpath/"test.md", testpath/"test.pdf"
    assert_predicate testpath/"test.pdf", :exist?
  end
end
