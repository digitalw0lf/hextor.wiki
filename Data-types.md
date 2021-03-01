Data types define how Hextor can extract values from binary data.

Each data type defines it's size and a method to convert raw data to meaningful value (and vice-versa).

Data types are used in "Value" tool page, as a basic building block for [[Data Structures|Structure-analyzer]] and in other tools.

Currently, following data types are supported. 

|Type name(s)|Size (bytes)|Comments|
|---|---|---|
|int8 i8|1|
|uint8 u8 char uchar byte|1|
|int16 i16 short|2|
|uint16 u16 word ushort|2|
|int32 i32 int long|4|
|uint32 u32 uint dword cardinal ulong|4|
|int64 i64|8|
|uint64 u64 qword|8|
|bin|1|Translates bytes to string like "10110011"
|float single|4|
|double|8|
|ansi|1|1-byte chars in default Ansi codepage
|unicode ucs2|2|2-byte Unicode (UCS-2) chars
|utf8|1+|Variable-sized UTF-8 chars

bin, ansi, unicode and utf8 types, when used in "Value" tool page, can process more then one element.

All ordinal data types have name aliases with "_t" suffix, like "int8_t".  
When used in structure descriptions, type names are not case sensitive. Note that [[scripting engine|Scripting]] has it's own types and spelling rules.

I plan to add a possibility to define new basic types with plugins in future.
