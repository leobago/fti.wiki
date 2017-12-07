 >> TODO  
[FTI HDF5 Datatypes](HDF5-Routines#fti-hdf5-datatypes)  
[FTI_InitType](HDF5-Routines#fti_inittype)  
[FTI_InitSimpleType](HDF5-Routines#fti_initsimpletype)  
[FTI_InitSimpleTypeWithNames](HDF5-Routines#fti_initsimpletypewithnames)  
[FTI_InitComplexType](HDF5-Routines#fti_initcomplextype)  
[FTI_InitComplexTypeWithNames](HDF5-Routines#fti_initcomplextypewithnames)  
[FTI_Protect](HDF5-Routines#fti_protect)  
[FTI_ProtectWithName](HDF5-Routines#fti_protectwithname)  
  
### FTI HDF5 Datatypes
[:arrow_up: Top](hdf5-routines)  

`FTIT_type` : This type allows handling data structures.  
`FTIT_complexType` : This type allows creating complex datatypes.
```C
typedef struct FTIT_complexType {
    FTIT_typeField      field[FTI_BUFS]; // Fields of the complex type.
    char                name[FTI_BUFS];  // Name of the complex type.
    int                 length;          // Number of types in complex type.
    int                 size;            // Size of the complex type.
} FTIT_complexType;

typedef struct FTIT_typeField {
    FTIT_type*          type;           // Field FTI type.
    int                 offset;         // Offset of the field in structure.
    int                 rank;           // Field rank (max. 32).
    int                 dimLength[32];  // Lenght of each dimention.
    char                name[FTI_BUFS]; // Name of the field.
} FTIT_typeField;
```

---------------------------------

### FTI_InitType  

[:arrow_up: Top](api-reference)  

> * Initializes a data type.

**DEFINITION**  
```C
int FTI_InitType ( FTIT_type *type , int size )
```
**INPUT**  

| Variable             |       What for?                          |
| -------------------- | ---------------------------------------- |
| <code><b>FTIT_type *</b> type</code>    | The data-type to be initialized    | 
| <code><b>int</b> size</code>  | The size of the data-type to be initialized  |

**OUTPUT**  

| Value             |       Reason                          |
| -------------------- | ---------------------------------------- |
| <code><b>FTI_SCES</b></code>    | Success                  | 

**DESCRIPTION**

FTI_InitType initializes a FTI data-type. A data-type which is not defined by default by FTI (see: [FTI Datatypes](API-Reference#fti-datatypes)), must be defined using this function in order to protect variables of that type with [FTI_Protect](API-Reference#fti_protect).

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

### FTI_InitSimpleType  

[:arrow_up: Top](api-reference)  

> * Initializes a simple data type with structure information for hdf5 file.
> * Names of types are generated automaticlly.
 
**DEFINITION**  
```C
int FTI_InitSimpleType ( FTIT_type *newType, FTIT_complexType *typeDefinition )
```
**INPUT**  

| Variable             |       What for?                          |
| -------------------- | ---------------------------------------- |
| <code><b>FTIT_type *</b> newType</code>    | The data-type to be initialized    | 
| <code><b>FTIT_complexType *</b> typeDefinition</code>  | The definition of the data-type to be initialized  |

**OUTPUT**  

| Value             |       Reason                          |
| -------------------- | ---------------------------------------- |
| <code><b>FTI_SCES</b></code>    | Success                  |
| <code><b>FTI_NSCS</b></code>    | No success               | 

**DESCRIPTION**

FTI_InitSimpleType initializes a simple FTI data-type with structure information for hdf5 file. A simple data-type is a structure without other structures inside.

**EXAMPLE**

```C
typedef struct A {
    int a;
    int b;
} A;

FTIT_complexType structAdef;
structAdef.field[0].type = &FTI_INTG;
structAdef.field[1].type = &FTI_INTG;
structAdef.field[0].offset = F_OFFSET(A, a);
structAdef.field[1].offset = F_OFFSET(A, b);
structAdef.length = 2;
structAdef.size = sizeof(A);

FTIT_type structAinfo;
FTI_InitSimpleType(&structAinfo , &structAdef);
```

---------------------------------

### FTI_InitSimpleTypeWithNames  

[:arrow_up: Top](api-reference)  

> * Initializes a simple data type with structure information for hdf5 file.
> * Names of types are given by user.
 
**DEFINITION**  
```C
int FTI_InitSimpleTypeWithNames ( FTIT_type *newType, FTIT_complexType *typeDefinition )
```
**INPUT**  

| Variable             |       What for?                          |
| -------------------- | ---------------------------------------- |
| <code><b>FTIT_type *</b> newType</code>    | The data-type to be initialized    | 
| <code><b>FTIT_complexType *</b> typeDefinition</code>  | The definition of the data-type to be initialized  |

**OUTPUT**  

| Value             |       Reason                          |
| -------------------- | ---------------------------------------- |
| <code><b>FTI_SCES</b></code>    | Success                  |
| <code><b>FTI_NSCS</b></code>    | No success               | 

**DESCRIPTION**

FTI_InitSimpleTypeWithNames initializes a simple FTI data-type with structure information for hdf5 file. A simple data-type is a structure without other structures inside.

**EXAMPLE**

```C
typedef struct A {
    int a;
    int b;
} A;

FTIT_complexType structAdef;
structAdef.field[0].type = &FTI_INTG;
structAdef.field[1].type = &FTI_INTG;
structAdef.field[0].offset = F_OFFSET(A, a);
structAdef.field[1].offset = F_OFFSET(A, b);
sprintf(structAdef.field[0].name, "int a");
sprintf(structAdef.field[1].name, "int b");
structAdef.length = 2;
structAdef.size = sizeof(A);

FTIT_type structAinfo;
FTI_InitSimpleTypeWithNames (&structAinfo , &structAdef);
```

---------------------------------

### FTI_InitSimpleTypeWithNames  

[:arrow_up: Top](api-reference)  

> * Initializes a complex data type with structure information for hdf5 file.
> * Names of types are generated automaticlly.
 
**DEFINITION**  
```C
int FTI_InitComplexType ( FTIT_type *newType, FTIT_complexType *typeDefinition )
```
**INPUT**  

| Variable             |       What for?                          |
| -------------------- | ---------------------------------------- |
| <code><b>FTIT_type *</b> newType</code>    | The data-type to be initialized    | 
| <code><b>FTIT_complexType *</b> typeDefinition</code>  | The definition of the data-type to be initialized  |

**OUTPUT**  

| Value             |       Reason                          |
| -------------------- | ---------------------------------------- |
| <code><b>FTI_SCES</b></code>    | Success                  |
| <code><b>FTI_NSCS</b></code>    | No success               | 

**DESCRIPTION**

FTI_InitSimpleTypeWithNames initializes a simple FTI data-type with structure information for hdf5 file. A simple data-type is a structure without other structures inside.

**EXAMPLE**

```C
typedef struct A {
    int a;
    int b;
} A;

FTIT_complexType structAdef;
structAdef.field[0].type = &FTI_INTG;
structAdef.field[1].type = &FTI_INTG;
structAdef.field[0].offset = F_OFFSET(A, a);
structAdef.field[1].offset = F_OFFSET(A, b);
sprintf(structAdef.field[0].name, "int a");
sprintf(structAdef.field[1].name, "int b");
structAdef.length = 2;
structAdef.size = sizeof(A);

FTIT_type structAinfo;
FTI_InitSimpleTypeWithNames (&structAinfo , &structAdef);
```

---------------------------------