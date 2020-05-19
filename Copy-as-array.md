Edit -> Copy as -> Array (delimited text)

Allows to copy selected data to clipboard as array source code or some another textual data representation, configured with templates.

![](images/CopyAsArray.png)

Text layout is defined with Json template. You can create additional templates in a Hextor data folder.

```javascript
{
 Name: "C/C++ array",
 Header: "%type% data[%count%] = {\r\n  ",
 Separator: ", ",
 LineSeparator: ",\r\n  ",
 Footer: "\r\n};\r\n",
 TypeNames: [
  ["ansi","char"],
  ["unicode","wchar"],
 ],
 NotationPrefix: [
  "0b","0","","0x","'","L'"],
 NotationSuffix: [
  "","","","","'","'"],
}
```

`TypeNames` defines type name aliases for this layout in form ["original_type_name", "type_name_in_this_layout"]

`NotationPrefix` and `NotationSuffix` are arrays of prefixes/suffixes for this notations: [Bin, Oct, Dec, Hex, AnsiChar, WideChar]

All string fields can contain macroses:  
`%count%` - count of elements in selected data. For example, if 12 bytes is selected and element type is "float", %count% will be 3  
`%count-1%` - this module does not supports real script expressions for now, so this is hard-coded as separate macros  
`%type%` - selected element type  
`%line%` - 1-based index of text line  

Json parser also performs escape sequence substitution (like "\r\n")
