Search -> Find/Replace...  
or  
Search -> Find/Replace in files...  
These menu items open the same window with different options pre-selected.

![](images/FindReplace.png)

Search features are almost the same for these modes.

In "Find in selected directories" mode, you can specify multiple paths and/or file masks, separated with semicolon.  
When using "Replace all" with "Find in selected directories", changes are written directly to files. In other modes, changes are applied to open editors and you should use "Save"/"Save all" to write them to files.

Executing "Replace" always shows replaced items in "Search result" tab so you can review changes made.

Note: "Ignore case" chackbox drastically slows down search. This may (or may not) be addressed in future versions.

## Extended search syntax

When "Extended syntax" option is checked, you can use wildcards and special expressions in search pattern.

### Wildcards

`?` matches any byte, for example: `hext?r`. If "Hex" option is selected, you should use two `?` for byte, for example: `01??03`

### Escape sequences

`\xAA` includes Hex byte in search text, for example: `last words\x0d\x0a`.  
To search for special characters `{`, `?`, `\`, escape it with `\`

### Values

You can search for integer/float/character values using this syntax:

```
{type:range}
{type:range:count}
```

`type` can be one of supported [[data types|Data-types]].  
`range` can be: single value, range of values `min..max`, list of ranges `v1..v2,v3..v4,...` . If range is prepended with `!`, this pattern matches any value NOT in range(s). Empty range matches any value.  
`count` can be exact value or a range `min_count..max_count`. Add "?" to make it non-greedy.  

Examples:

`{u32:1000}` finds 32-bit value 1000  
`{u8:0..0x1F:1..100}` finds up to 100 unprintable characters  
`\x0a{u8:!10,13:100..10000}` finds text lines between 100 and 10000 chars long  
`{float:1.333}` finds 4-byte float with a value 1.333, using non-strict comparison  
`{unicode:'Ё','А'..'Я'}` finds Russian letters  
`{u16:0xBAAD}{u8::0..10?}{u16:0xF00D}` finds value `0xBAAD` near to value `0xF00D`  

Greediness:

By default, searching for `{type:value:min_count..max_count}` is greedy. Adding "?" makes it non-greedy. For example, in file:  
`00 01 00 02 03 00`  
`\x00{u8::1..10}\x00` matches entire buffer `00 01 00 02 03 00`,  
`\x00{u8::1..10?}\x00` matches only `00 01 00`  
  
