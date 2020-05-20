DataStruct analyzer is a powerful tool to inspect and modify structures.

It allows to parse data in file using C-like structure description.

![](images/DataStruct.png)

You can apply structure description to entire file or only selected block. Hextor will parse specified data and show structure tree. You can then click tree node to show it's position in file or double-click it to change field value.

Structure description is similar to type definition in C/C++, with some additions and limitations. It can contain following elements.

### Basic fields
_data_type_ _names_list_;

Examples:  
```c++
char a;  
int x, y;
```

### Structures
{  
  _fields_list_  
} _names_list_;  

Examples:  
```c++
{  
  char R, G, B;  
} color1, color2;  
```

### Arrays
_data_type_ _name_[_count_];

Where:  
_data_type_ can be either one of basic types or a structure  
_count_ is a Script expression that will be evaluated when Hextor begins to interpret this field in file.

In _count_ expression, you can use already parsed fields. Two additional virtual fields are defined for arrays: _length_ is equal to length of array, and _index_ is equal to 0-based index of currently parsed item of this array (see examples below).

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

### "if" construction

if (_condition_) _statement_;

if (_condition_) _statement1_  
else _statement2_;

TODO

### "switch" construction

switch (_expression_) {  
  case _expression1_: _statement1_;  
  case _expression2_: _statement2_;  
  default: _statement3_;  
}

TODO

### Directives
TODO
