DataStruct analyzer is a powerful tool to inspect and modify structures.

It allows to parse data in file using C-like structure description.

![](images/DataStruct.png)

You can apply structure description to entire file or only selected block. Hextor will parse specified data and show structure tree. You can then click tree node to show it's position in file or double-click it to change field value. Structure tree view is automatically updated when you change data in editor.

Structure that is shown at "Struct" tool tab is also available to scripts under the name "ds".

For example, if you have parsed some BMP file into structure, you can access and modify it's fields like this:

```javascript
ds.bmiHeader.biXPelsPerMeter = ds.bmiHeader.biXPelsPerMeter * 2;
```

## Structure description syntax

Structure description is similar to type definition in C/C++, with some additions and limitations.

Description consists of statements.  
Each statement is either:
* Type name and a list of field names (Example: `int a, b;`)  
    (type may be one of [[basic types|Data-types]] or a structure)
* Conditional construction like "if"/"switch"
* Directive
* User type definition (typedef)
* JScript statement (for example, assignment to helper variable). Everything that structure parser cannot recognize as a valid DataStruct statement, it tries to execute as JScript.

Statements must be separated with semicolon, except for directives. Directive is always ended at line break.

### Basic fields
_data_type_ _names_list_;

Examples:  
```c++
char a;
int x, y;
```

### Structures
{  
  _statements_  
} _names_list_;  

Examples:  
```c++
{
  char R, G, B;
  char alpha;
} color1, color2;
```
Hextor allows nameless structures. Usually they are used with conditional constructions like "if"/"switch" (see below).

### Unions
union {  
  _statements_  
} _names_list_;  

Examples:  
```c++
union {
  {u8 R, G, B, A;};
  {u32 value;};
} color;
```
All statements in a union are mapped to the same data block. Don't forget to correctly group individual fields into statements.  

### Arrays
_data_type_ _name_[_count_];

Where:    
_data_type_ can be either one of [[basic types|Data-types]] or a structure  
_count_ is a [[script|Scripting]] expression that will be evaluated when Hextor begins to interpret this field in file.  

In _count_ expression, you can use already parsed fields.

Three additional virtual fields are defined for arrays:  
_index_ is equal to 0-based index of currently parsed item of this array. It can be used during structure parsing, see examples below.  
_length_ is equal to length of array. In scripts, you can also use _length_ to change the length of array if it has fixed-size elements (see below).  
_size_ is total array size in bytes. For example, it can be used to abort array parsing when its size reaches known limit, defined by previous fields.  

Examples:
```c++
int x[10], y[10];
```
```c++
{
  uint8 r, g, b;
} colors[3];
```
```c++
int cnt;
byte x[cnt];
```
```c++
DWORD section_size;  // Total size of all chunks
{
  ansi chunk_type[4];
  DWORD chunk_size;
  char data[chunk_size];
  if (chunks.size >= section_size) break;  // End of section
} chunks[];
```
```c++
int blocks_count;
{
  int data_type;
  int data_size;  // Size of corresponding data_block in bytes
} headers[blocks_count];
{
  uint16 data[headers[data_blocks.index].data_size / 2];  // Each data_block's data size is defined in corresponding header
} data_blocks[blocks_count];
```
Possible data for this structure:

![](images/DataStruct_Array.png)

**Changing array size**

After a structure with array is parsed, you can use scripts to modify data and change array length. Assigning array's _length_ field adds or removes elements at the end of array.  
For example, if your data structure is:

```c++
int len;
byte data[len];
```

You can add more elements by running script:

```javascript
ds.data.length = ds.len + 1;  // Insert element
ds.data[ds.len] = 123;        // New elements are filled with zero by default
ds.len = ds.data.length;      // Array size indicator in original data should be modified explicitly
```

**Lazy array loading**

If elements of array are of fixed size (for example, one of basic types or a structures which do not contain variable-sized arrays), actual data of array is not read from file during structure parsing, but is read only when array elements are actually used (viewed in GUI or accessed from scripts).  
This allows to quickly parse even large files (hundreds of megabytes) if they contain large sections with simple internal structure (e.g. byte arrays).
Currently, Hextor allocates an array of pointers for actual array elements when you first access array items above first 1024 indices; this requires 8 bytes of memory for every element. This may be improved in future versions.


### "if" construction

if (_condition_) _statement_;

if (_condition_) _statement1_  
else _statement2_;

_condition_ is a [[script|Scripting]] expression yielding a boolean value.  
_statement_ is any valid statement, including structures and another conditional constructions.

Examples:

```c++
byte version;
int x, y;
if (version >= 2)
  word flags;
```
```c++
{
  byte record_type;
  byte record_size;
  if (record_type == 2) {  // record with known structure
    int x, y;
    char unknown[record_size - 8];  // just in case if structure has more fields, we rely on specified size
  }
  else {  // all other records
    char data[record_size];

  }
}
```
Technically, block of statements enclosed in {} is a structure. In case of conditional statements, nameless structures are often used just to combine several statements. Nameless structure must be followed by ";", "else" or "}", otherwise next lexem will be interpreted as structure name.
```c++
if (a>1) {
  int b;
}
int c;  // Error here - "int" is treated as structure name. Semicolon after "}" is needed.
```
Such nameless structures are flattened in tree view.

### "switch" construction

switch (_expression_) {  
  case _constant_list_1_: _statement1_;  
  case _constant_list_2_: _statement2_;  
  default: _statement3_;  
}

_expression_ is a [[script|Scripting]] expression yielding a number or a character value.  
_constant_list_ defines a set of values (numbers or characters enclosed in single quotes). Set is written as comma-separated list of constants and ranges in form value1..value2. Types of _expression_ and constants in list must match.  

There is no fallthrough or "break" statements. "default" case is optional.

Examples:

```c++
{
  uint16_t msg_size;
  ansi msg_type;
} header;
switch (header.msg_type) {
  case 'F': ansi data[header.msg_size];
  case 'A': {
    uint8_t multi_id;
    uint16_t msg_id;
    ansi message_name[header.msg_size-3];
  };
  default: uint8 unknown[header.msg_size];
}
```
```c++
byte rec_type;
switch (rec_type) {
  case 0: char a;
  case 1, 3, 5..10: word b;
  case 2, 4: int c;
}
```

### "break"

_break_ command, when used inside an array of structures, interrupts array parsing. For example, following code parses a list of strings until a zero-length string is found.

```c++
{
  byte len;
  if (len == 0) break;
  ansi str[len];
} items[];
```

### "continue"

_continue_ command, when used inside an array of structures, skips the rest of current structure and begins parsing next array element.

```c++
{
  byte len;
  if (len == 0) continue;
  ansi str[len];
  int32 type;
} items[];
```

### Helper variables

var _identifier_ = _expression_;

Creates a temporary local variable that can be used in expressions, but does not itself exists in the file.

Example:

```c++
byte version;
var items_count = (version >= 2) ? 5 : 3;
byte ivalues[items_count];
float fvalues[items_count];
```

### User type definition (typedef)

typedef _type_definition_ _names_list_

_type_definition_ is either:  
* One of basic data types  
* Structure enclosed in "{ }"  

Examples:

```c++
typedef uint8_t triplet[3];
typedef {
  char len;
  ansi chars[len];
} string;
// These types can be used later in structure
triplet clr;
string caption;
```

### Directives

Directives start with "#" and end at line break. They affect either previous or next statements (depends on directive).

Currently, following directives are supported:

**#addr _expression_**  
Jump to specified (absolute) address in file. Next field will start from this address.  
Example:  
```c++
// This is from PE file structure description.
// Address of each section in file is stored in "PointerToRawData" field of 
// corresponding section header.
{
  #addr image_section_header[sections.index].PointerToRawData
  byte data[image_section_header[sections.index].SizeOfRawData];
} sections[image_file_header.NumberOfSections];
```

_cur_addr_ built-in variable contains current absolute address in file and can be used to seek forward or backward, for example:  

```c++
#addr cur_addr-1
```

**#align _value_**  
Aligns all basic fields in a structure to not cross specified boundary, similar to "#pragma pack(value)".  
_value_ should be a numeric constant.  
Example:  
```c++
{
  {
    #align 4
    char a, b;
    // There will be 2 unused bytes before x
    int32 x;
  } subrecord;
  char n;
  int32 m;  // These are not aligned
} rec[10];
```
#align directive can be located anywhere inside structure description, not only at start. Anyway it affects entire structure in which it is defined and all it's sub-structures (but not it's parent structure).  
Fields are aligned relative to their parent structure starting address. To align structure itself, use #align_pos directive.

**#align_pos _expression_**  
Align next field by specified count of bytes relative from current structure start.  
If used at the end of structure, forces it's size to align upwards to specified boundary.  
Supports script expressions.  
Example:  
```c++
// This is from BMP file structure description.
// Each row is padded to align by 4 bytes
{
  uint8 data[Math.floor((bmiHeader.biWidth*bmiHeader.biBitCount-1)/8)+1];
  // Align rows to 4 bytes
  #align_pos 4
} rows[Math.abs(bmiHeader.biHeight)];
```

**#bigendian**  
**#littleendian**  
Defines endianness of all following fields. Default is little endian.  
Example:  
```c++
int a;  // this field is little endian
#bigendian
int b, c;  // these fields are big endian
```

**#format _notation_**  
Defines display format for a field(s) in previous statement. Currently, following formats are supported: `bin` `dec` `hex`.

Examples:
```c++
dword offset, size; #format hex
```

**#hint _expression_**  
Display custom hint in a structure viewer for this field. _Expression_ is a JScript expression that can refer to other fields and helper variables. This can be used for user-defined interpretation of data.

Examples:
```c++
uint32 tm; #hint new Date((tm + 1262304000)*1000)
        // tm contains seconds since 2010-01-01. To get Unixtime, add 1262304000
```
See also structures in VarLenInt built-in examples.

**#itemhint _expression_**  
If used after an array definition, sets a hint for individual array items (instead of entire array object). See `#hint`.

**#size _expression_**  
If used after an array with unspecified length, then actual element count is determined by given data size.

Examples:
```c++
DWORD section_size;  // Total size of all chunks
{
  ansi chunk_type[4];
  DWORD chunk_size;
  char data[chunk_size];
} chunks[];  #size section_size  // Chunks count is determined by section size
```

**#valid _constant_list_**  
Defines acceptable value or a set of values for a field(s) in previous statement. Fields whose values do not fall into the valid set are highlighted in the resulting structure.  
_constant_list_ is written as comma-separated list of constants and ranges in form value1..value2.  

Examples:
```c++
uint16 magic; #valid 0x4D42  // "BM"
byte version; #valid 1, 3..5
int width, height; #valid 0..1023  // Applies to both fields
```
Currently, `#valid` for a character array like "BM" is not supported. Only for numbers and for single characters.
