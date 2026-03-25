@rem  Note: HtmlHelp project (Hextor.hhp) should be maintained manually

@mkdir html\images
@copy images html\images\
@echo -------- Converting MD to HTML --------
@for %%I in (*.md) do pandoc -f gfm %%I -s --css=HextorManual.css --include-in-header=html\header_include.inc -o html\%%~nI.html
@cd html
@echo -------- Converting internal links --------
@for %%I in (*.html) do GFMlinks2HTML.exe %%I
@echo -------- Compiling CHM --------
@"c:\Program Files (x86)\HTML Help Workshop\hhc.exe" Hextor.hhp
@cd ..
@pause
