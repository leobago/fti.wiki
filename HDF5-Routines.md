[FTI macros](HDF5-Routines#fti-macros)  
[FTI_InitType](HDF5-Routines#fti_inittype)   
[FTI_InitComplexType](HDF5-Routines#fti_initcomplextype)  
[FTI_AddSimpleField](HDF5-Routines#fti_addsimplefield)  
[FTI_AddComplexField](HDF5-Routines#fti_addcomplexfield)  
[FTI_Protect](HDF5-Routines#fti_protect)  
[FTI_ProtectWithName](HDF5-Routines#fti_protectwithname)  
[HDF5 struct example](HDF5-Routines#hdf5-struct-example)  
  
### FTI macros
  
[:arrow_up: Top](hdf5-routines)  
  
`F_OFFSET` : This macro should be used to calculate the offset of the field in a structure.
```C
#define F_OFFSET(TYPE, MEMBER) ((size_t) &((TYPE *)0)->MEMBER)
```
---------------------------------

### FTI_InitType  

[:arrow_up: Top](hdf5-routines)  

**DESCRIPTION**

`FTI_InitType` initializes a FTI data-type that will be treated as binary data in hdf5 file (see: [FTI_InitType](api-reference#fti_inittype) for more information).

**EXAMPLE**

```C
typedef struct A {
    int a;
    int b;
} A;
FTIT_type structAinfo ;
//sizeof sturct is safest due to padding
//in more complex structs
FTI_InitType(&structAinfo , sizeof(A));
```

---------------------------------

### FTI_InitComplexType  

[:arrow_up: Top](hdf5-routines)  

> * Initializes a complex data type with structure information for hdf5 file.
 
**DEFINITION**  
```C
int FTI_InitComplexType ( FTIT_type *newType, FTIT_complexType *typeDefinition, int length, size_t size, char* name )
```
**INPUT**  

| Variable             |       What for?                          |
| -------------------- | ---------------------------------------- |
| <code><b>FTIT_type *</b> newType</code>    | The data-type to be initialized    | 
| <code><b>FTIT_complexType *</b> typeDefinition</code>  | The definition of the data-type to be initialized  | 
| <code><b>int </b> length</code>  | Number of fields in a structure  | 
| <code><b>size_t </b> size</code>    | The size of a structure    | 
| <code><b>char *</b> name</code>  | Name of the new datatype in hdf5file.  |

**OUTPUT**  

| Value             |       Reason                          |
| -------------------- | ---------------------------------------- |
| <code><b>FTI_SCES</b></code>    | Success                  |
| <code><b>FTI_NSCS</b></code>    | No success               | 

**DESCRIPTION**

`FTI_InitComplexType` initializes a complex FTI data-type with structure information for hdf5 file.  
If `name` is set to `NULL` FTI will set default value (`"Type{id}"`).  
**EXAMPLE**

```C
typedef struct A {
    int a;
    int b;
} A;

typedef struct B {
    A structA;
    int c[5][4];
} B;

FTIT_complexType structAdef;
addSimpleField(&structAdef, &FTI_INTG, F_OFFSET(A, a), 0, "int a");
addSimpleField(&structAdef, &FTI_INTG, F_OFFSET(A, b), 1, "int b");

FTIT_type structAinfo;
FTI_InitComplexType(&structAinfo , &structAdef), 2, sizeof(A), "struct A");

FTIT_complexType structBdef;
addSimpleField(&structBdef, &structAinfo, F_OFFSET(B, structA), 0, "A structA");
int dimLength[] = {5, 4};
addComplexField(&structBdef, &FTI_INTG, F_OFFSET(B, c), 2, dimLength, 1, "int array c");

FTIT_type structBinfo;
FTI_InitComplexType(&structBinfo , &structBdef, 2, sizeof(B), "struct B");
```

---------------------------------

### FTI_AddSimpleField  

[:arrow_up: Top](hdf5-routines)  

> * Adds information about a field to a type definition.
> * Simple field is a field that isn't an array.

**DEFINITION**  
```C
void FTI_AddSimpleField ( FTIT_complexType* typeDefinition, FTIT_type* ftiType, size_t offset, int id, char* name )
```
**INPUT**  

| Variable             |       What for?                          |
| -------------------- | ---------------------------------------- |
| <code><b>FTIT_complexType *</b> typeDefinition</code>    | The definition of the data-type to add field  | 
| <code><b>FTIT_type *</b> ftiType</code>  | The definition of the data-type to be initialized  |
| <code><b>size_t</b> offset</code>    | Offset of the field in the structure    | 
| <code><b>int</b> id</code>  | Id of the field  |
| <code><b>char *</b> name</code>  | Name of the field in hdf5file.  |

**DESCRIPTION**

`FTI_AddSimpleField` adds information about a simple field in complex datatype to a type definition.
If user pass `NULL` to `name` then default name is used.
If given id was previously added, the field with that id is updated.

**EXAMPLE**

```C
typedef struct A {
    int a;
    int b;
} A;

FTIT_complexType structAdef;

FTI_AddSimpleField(&structAdef, $FTI_INTG, F_OFFSET(A, a), 0, "int a");
FTI_AddSimpleField(&structAdef, $FTI_INTG, F_OFFSET(A, b), 1, "int b");

FTIT_type structAinfo;
FTI_InitComplexType(&structAinfo , &structAdef, 2, sizeof(A), "struct A");

```

---------------------------------

### FTI_AddComplexField  

[:arrow_up: Top](hdf5-routines)  

> * Adds information about a field to a type definition.
> * Complex field is a field that is an array.
 
**DEFINITION**  
```C
void FTI_AddComplexField ( FTIT_complexType* typeDefinition, FTIT_type* ftiType, size_t offset, int rank, int* dimLength, int id, char* name )
```
**INPUT**  

| Variable             |       What for?                          |
| -------------------- | ---------------------------------------- |
| <code><b>FTIT_complexType *</b> typeDefinition</code>    | The definition of the data-type to add field  | 
| <code><b>FTIT_type *</b> ftiType</code>  | The definition of the data-type to be initialized  |
| <code><b>size_t</b> offset</code>    | Offset of the field in the structure    | 
| <code><b>int</b> rank</code>    | Number of dimensions    | 
| <code><b>int *</b> dimLength</code>    | Length of each dimension    | 
| <code><b>int</b> id</code>  | Id of the field  |
| <code><b>char *</b> name</code>  | Name of the field in hdf5file.  |

**DESCRIPTION**

`FTI_AddComplexField` adds information about a complex field in complex datatype to a type definition.
Complex field is a field that is an array.
If user pass `NULL` to `name` then default name is used.
If given id was previously added, the field with that id is updated.

**EXAMPLE**

```C
typedef struct A {
    int a;
    int b[5][4];
} A;

FTIT_complexType structAdef;

FTI_AddSimpleField(&structAdef, $FTI_INTG, F_OFFSET(A, a), 0, "int a");
int dimLength[] = {5, 4};
FTI_AddComplexField(&structAdef, $FTI_INTG, F_OFFSET(A, b), 2, &dimLength, 1, "int array b");

FTIT_type structAinfo;
FTI_InitComplexType(&structAinfo , &structAdef, 2, sizeof(A), "struct A");

```

---------------------------------

### FTI_Protect 

[:arrow_up: Top](hdf5-routines)  

> * Stores metadata concerning the variable to protect.
> * Name of a variable is set to default.

**DESCRIPTION**

`FTI_Protect` (see: [FTI_Protect](api-reference#fti_protect) for more information) is used to add data fields to the list of protected variables.

**EXAMPLE**

```C
typedef struct A {
    int a;
    int b;
} A;

FTIT_complexType structAdef;
FTIT_type structAinfo;
.
.
.
FTI_InitComplexType(&structAinfo , &structAdef, 2, sizeof(A), NULL);
A someVariable;
FTI_Protect(1, &someVariable, structAinfo);
```

---------------------------------

### FTI_ProtectWithName

[:arrow_up: Top](hdf5-routines)  

> * Stores metadata concerning the variable to protect.
> * Name of a variable is given by user.

**DEFINITION**  
  
```C
int FTI_ProtectWithName ( int id, void *ptr, long count, FTIT_type type, char *name )
```
  
**INPUT**    

  
| Variable             |       What for?                          |
| -------------------- | ---------------------------------------- |
| <code><b>int</b> id</code>    | Unique ID of the variable to protect    | 
| <code><b>void *</b> ptr</code>  | Pointer to memory address of variable  |
| <code><b>long</b> count</code>  | Number of elements at memory address  |
| <code><b>FTIT_type</b> type</code>  | FTI data type of variable to protect  |
| <code><b>char *</b> name</code>  | Name of the variable to write in hdf5 file  |


**OUTPUT**  

| Value             |       Reason                          |
| -------------------- | ---------------------------------------- |
| <code><b>FTI_SCES</b></code>    | Success                  | 
| <code><b>FTI_NSCS</b></code>    | No success   | 
  
**DESCRIPTION**

`FTI_ProtectWithName` is used the same way as `FTI_Protect`. The difference is that this function provides a name of variable to protect that will be stored in hdf5 checkpoint file.

**EXAMPLE**

```C
typedef struct A {
    int a;
    int b;
} A;

FTIT_complexType structAdef;
FTIT_type structAinfo;
.
.
.
FTI_InitComplexType(&structAinfo , &structAdef, 2, sizeof(A), "struct A");
A someVariable;
FTI_ProtectWithName(1, &someVariable, structAinfo, "someVariable");
```

---------------------------------

### HDF5 struct example

[:arrow_up: Top](hdf5-routines)  

Code of the struct in example:
```C
struct myStruct {
    char myChars[10];
    int intArray3D[2][3][4];
    long myLong;
};

FTIT_complexType myStructDef;
int dimLength[3];

dimLength[0] = 10;
addComplexField(&myStructDef, &FTI_CHAR, F_OFFSET(struct myStruct, myChars), 1, dimLength, 0, "my_sweet_chars");

dimLength[0] = 2;
dimLength[1] = 3;
dimLength[2] = 4;
addComplexField(&myStructDef, &FTI_INTG, F_OFFSET(struct myStruct, intArray3D), 3, dimLength, 1, "3D_int_array");

addSimpleField(&myStructDef, &FTI_LONG, F_OFFSET(struct myStruct, myLong), 2, "my_long");

FTIT_type myStructInfo;
InitComplexType(&myStructInfo, &myStructDef, 3, sizeof(struct myStruct), "my_complex_struct");

```
#### Graphical representation of FTIT_complexType myStructDef:
![FTIT_complexType](https://github.com/leobago/fti/blob/hdf5support/doc/FTIT_complexType.png)
  
#### Example:
```C
struct myStruct example;
sprintf(example.myChars, "simplestr");
int i, j, k;
for (i = 0; i < 2; i++)
    for (j = 0; j < 3; j++)
        for(k = 0; k < 4; k++)
           example.intArray3D[i][j][k] = 100 * i  + 10 * j + k;
example.myLong = 1234560;
FTI_ProtectWithName(1, &example, 1, myStructInfo, "example");
```

OUTPUT:
```
HDF5 "Type2.h5" {
GROUP "/" {
   GROUP "dataset" {
      DATASET "example" {
         DATATYPE  "/datatype/my_complex_struct"
         DATASPACE  SIMPLE { ( 1 ) / ( 1 ) }
         DATA {
         (0): {
               [ 115, 105, 109, 112, 108, 101, 115, 116, 114, 0 ],
               [ 0, 1, 2, 3,
                  10, 11, 12, 13,
                  20, 21, 22, 23,
                  100, 101, 102, 103,
                  110, 111, 112, 113,
                  120, 121, 122, 123 ],
               1234560
            }
         }
      }
   }
   GROUP "datatype" {
      DATATYPE "my_complex_struct" H5T_COMPOUND {
         H5T_ARRAY { [10] H5T_STD_I8LE } "my_sweet_chars";
         H5T_ARRAY { [2][3][4] H5T_STD_I32LE } "3D_int_array";
         H5T_STD_I64LE "my_long";
      }
   }
}
}
```
