Some Hextor screenshots and use cases:
| | |
| -- | -- |
| <a href="./images/DataStruct.png"><img title="Structure viewer" src="./images/DataStruct.png" width=150 /></a> | Use structure viewer to analyze structured data and edit individual fields. [Structure definition syntax](Structure-analyzer) is similar to c/c++ and supports variable-length arrays, conditional evaluation, field alignment and more. |
| <img title="File compare" src="./images/FileCompare.png" height=150 /> | Compare binary files side-by-side. Advanced compare algorithm detects block insertion/deletion. You can also specify address range for comparison, e.g. to compare file on disk with its image in memory. |
| <img title="Scripting" src="./images/Scripting.png" height=150 /> | Use JScript to automate routine tasks, e.g. apply some editing to all open files |
| <img title="DepthMap embedded in Jpeg file" src="./images/DepthmapInsideJpeg.png" height=150 /> | View data as bitmap. Useful for finding depthmaps and other tabular data in complex files |
| <img title="Search syntax" src="./images/SearchExpressions.png" height=150 /> | [Extended Search syntax](Search-and-replace) is like Regular expressions for binary files. For example, find places in code where 32-bit value 100 is used near to 32-bit value 68: `{u32:100}{u8::0..32}{u32:68}` |
| <img title="Find-and-replace in folder" src="./images/FindAndReplaceInFolder.png" height=150 /> | Search-and-Replace in folder example: Convert unix line-breaks (0x0a not preceded by 0x0d) to Windows line-break (\x0d\x0a)<br>`({u8:!0x0d}){u8:0x0a}` -> `$1\r\n` |
| <img title="Process live patching" src="./images/ProcMem_Asm.png" height=150 /> | Use process memory viewer together with disassembler view to live-patch a code of running program |
| <img title="Text editor mode" src="./images/TextMode_Search.png" height=150 /> | "Text editor" mode for convenient work with large text files, e.g. search-and-replace in database dumps. Like with binary files, theoretical size limit is exabytes. <br>To enter text editor mode, select "Line breaks" in byte column width selector on toolbar |
