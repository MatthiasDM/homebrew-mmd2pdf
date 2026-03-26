PREFIX ?= /usr/local

install:
	@mkdir -p $(PREFIX)/bin
	@cp bin/mmd2pdf $(PREFIX)/bin/mmd2pdf
	@chmod +x $(PREFIX)/bin/mmd2pdf
	@echo "Installed mmd2pdf to $(PREFIX)/bin/mmd2pdf"

uninstall:
	@rm -f $(PREFIX)/bin/mmd2pdf
	@echo "Removed mmd2pdf from $(PREFIX)/bin/"

.PHONY: install uninstall
