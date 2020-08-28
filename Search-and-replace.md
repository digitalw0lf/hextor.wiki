Search -> Find/Replace...  
or  
Search -> Find/Replace in files...  
These menu items open the same window with different options pre-selected.

![](images/FindReplace.png)

Search features are almost the same for these modes.

In "Find in selected directories" mode, you can specify multiple paths and/or file masks, separated with semicolon.  
When using "Replace all" with "Find in selected directories", changes are written directly to files. In other modes, changes are applied to open editors and you should use "Save"/"Save all" to write them to files.

Executing "Replace" always shows replaced items in "Search result" tab so you can review changes made.

## Extended search syntax

When "Extended syntax" option is checked, you can use wildcards and special expressions in search pattern.

### Wildcards

`?` matches any byte, for example: `hext?r`. If "Hex" option is selected, you should use two `?` for byte, for example: `01??03`

### Values

You can search for integer/float values using this syntax:

```
{type:range}
{type:range:count}
```

`type` can be one of supported [[data types|Data-types]].  
`range` can be: single value, range of values `min..max`, list of ranges `v1..v2,v3..v4,...` . If range is prepended with `!`, this pattern matches any value NOT in range(s).  
`count` can be exact value or a range `min_count..max_count`.  

Examples:

`{u32:1000}` finds 32-bit value 1000  
`{u8:0..0x1F:1..100}` finds up to 100 unprintable characters  
`\x0a{u8:!10,13:100..10000}` finds text lines between 100 and 10000 chars long  
`{float:1.333}` finds 4-byte float with a value 1.333, using non-strict comparison  

Note that in current version, values search is always "greedy" and does not considers non-greedy matching paths. For example,  expression `{u8:0..255:1..100}R` will not find "BAR", because first part matches "R" too. You should use something like `{u8:!0x52:1..100}R` (0x52 is "R")

### Escape sequences

`\xAA` includes Hex byte in search text, for example: `last words\x0d\x0a`.  
To search for special characters `{`, `?`, `\`, escape it with `\`