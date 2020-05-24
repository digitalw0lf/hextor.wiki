@rem  Note: HtmlHelp project (Hextor.hhp) should be maintained manually

mkdir html\images
copy images html\images\
for %%I in (*.md) do pandoc -f gfm %%I -s --css=HextorManual.css --include-in-header=html\header_include.inc -o html\%%~nI.html
@cd html
for %%I in (*.html) do GFMlinks2HTML.exe %%I
"d:\Program Files (x86)\HTML Help Workshop\hhc.exe" Hextor.hhp
@pause