[FTI HDF5 Datatypes](HDF5-Routines#fti-hdf5-datatypes)  
[FTI_InitType](HDF5-Routines#fti_inittype)  
[FTI_InitSimpleType](HDF5-Routines#fti_initsimpletype)  
[FTI_InitSimpleTypeWithNames](HDF5-Routines#fti_initsimpletypewithnames)  
[FTI_InitComplexType](HDF5-Routines#fti_initcomplextype)  
[FTI_InitComplexTypeWithNames](HDF5-Routines#fti_initcomplextypewithnames)  
[FTI_Protect](HDF5-Routines#fti_protect)  
[FTI_ProtectWithName](HDF5-Routines#fti_protectwithname)  
[HDF5 struct example](HDF5-Routines#hdf5-struct-example)  
  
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

[:arrow_up: Top](hdf5-routines)  

**DESCRIPTION**

`FTI_InitType` initializes a FTI data-type that will be treated as binary data in hdf5 file (see: [FTI_InitType](api-reference#fti_inittype) for more details).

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

[:arrow_up: Top](hdf5-routines)  

> * Initializes a simple data type with structure information for hdf5 file.
> * Names of types are generated automatically.
 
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

| Value             |       Reason                           |
| -------------------- | ----------------------------------- |
| <code><b>FTI_SCES</b></code>    | Success                  |
| <code><b>FTI_NSCS</b></code>    | No success               | 

**DESCRIPTION**

`FTI_InitSimpleType` initializes a simple FTI data-type with structure information for hdf5 file. A simple data-type is a structure without arrays and other structures inside.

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

[:arrow_up: Top](hdf5-routines)  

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

`FTI_InitSimpleTypeWithNames` initializes a simple FTI data-type with structure information for hdf5 file. A simple data-type is a structure without arrays and other structures inside.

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
sprintf(structAdef.name, "struct A");
structAdef.length = 2;
structAdef.size = sizeof(A);

FTIT_type structAinfo;
FTI_InitSimpleTypeWithNames(&structAinfo , &structAdef);
```

---------------------------------

### FTI_InitComplexType  

[:arrow_up: Top](hdf5-routines)  

> * Initializes a complex data type with structure information for hdf5 file.
> * Names of types are generated automatically.
 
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

`FTI_InitComplexType` initializes a complex FTI data-type with structure information for hdf5 file. A complex data-type is a structure which contains arrays and other structures.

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
structAdef.field[0].type = &FTI_INTG;
structAdef.field[1].type = &FTI_INTG;
structAdef.field[0].offset = F_OFFSET(A, a);
structAdef.field[1].offset = F_OFFSET(A, b);

structAdef.length = 2;
structAdef.size = sizeof(A);

FTIT_type structAinfo;
FTI_InitSimpleType(&structAinfo , &structAdef);

FTIT_complexType structBdef;
structBdef.field[0].type = &structAinfo;
structBdef.field[1].type = &FTI_INTG;
structBdef.field[0].offset = F_OFFSET(B, structA);
structBdef.field[1].offset = F_OFFSET(B, c);
structBdef.field[0].rank = 1;
structBdef.field[1].rank = 2;
structBdef.field[0].dimLength[0] = 1;
structBdef.field[1].dimLength[0] = 5;
structBdef.field[1].dimLength[1] = 4;
structBdef.length = 2;
structBdef.size = sizeof(B);

FTIT_type structBinfo;
FTI_InitComplexType(&structBinfo , &structBdef);
```

---------------------------------

### FTI_InitComplexTypeWithNames 

[:arrow_up: Top](hdf5-routines)  

> * Initializes a complex data type with structure information for hdf5 file.
> * Names of types are given by user.
 
**DEFINITION**  
```C
int FTI_InitComplexTypeWithNames ( FTIT_type *newType, FTIT_complexType *typeDefinition )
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

`FTI_InitComplexTypeWithNames` initializes a complex FTI data-type with structure information for hdf5 file. A complex data-type is a structure which contains other structures.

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
structAdef.field[0].type = &FTI_INTG;
structAdef.field[1].type = &FTI_INTG;
structAdef.field[0].offset = F_OFFSET(A, a);
structAdef.field[1].offset = F_OFFSET(A, b);
sprintf(structAdef.field[0].name, "int a");
sprintf(structAdef.field[1].name, "int b");
sprintf(structAdef.name, "struct A");
structAdef.length = 2;
structAdef.size = sizeof(A);

FTIT_type structAinfo;
FTI_InitSimpleTypeWithNames(&structAinfo , &structAdef);

FTIT_complexType structBdef;
structBdef.field[0].type = &structAinfo;
structBdef.field[1].type = &FTI_INTG;
structBdef.field[0].offset = F_OFFSET(B, structA);
structBdef.field[1].offset = F_OFFSET(B, c);
structBdef.field[0].rank = 1;
structBdef.field[1].rank = 2;
structBdef.field[0].dimLength[0] = 1;
structBdef.field[1].dimLength[0] = 5;
structBdef.field[1].dimLength[1] = 4;
sprintf(structBdef.field[0].name, "A structA");
sprintf(structBdef.field[1].name, "int c");
sprintf(structBdef.name, "struct B");
structAdef.length = 2;
structAdef.size = sizeof(B);

FTIT_type structBinfo;
FTI_InitComplexTypeWithNames(&structBinfo , &structBdef);
```

---------------------------------

### FTI_Protect 

[:arrow_up: Top](hdf5-routines)  

> * Stores metadata concerning the variable to protect.
> * Names of variables are generated automatically.

**DESCRIPTION**

`FTI_Protect` (see: [FTI_Protect](api-reference#fti_protect) for details) is used to add data fields to the list of protected variables.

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
FTI_InitSimpleType(&structAinfo , &structAdef);
A someVariable;
FTI_Protect(1, &someVariable, structAinfo);
```

---------------------------------

### FTI_ProtectWithName

[:arrow_up: Top](hdf5-routines)  

> * Stores metadata concerning the variable to protect.
> * Names of variables are given by user.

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
FTI_InitSimpleType(&structAinfo , &structAdef);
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
myStructDef.length = 3;
myStructDef.size = sizeof(myStruct);
sprintf(myStructDef.name, "my_complex_struct");

myStructDef.field[0].type = &FTI_CHAR;
myStructDef.field[0].offset = F_OFFSET(myStruct, myChars);
myStructDef.field[0].rank = 1;
myStructDef.field[0].dimLength[0] = 10;
sprintf(myStructDef.field[0].name, "my_sweet_chars");

myStructDef.field[1].type = &FTI_INTG;
myStructDef.field[1].offset = F_OFFSET(myStruct, intArray3D);
myStructDef.field[1].rank = 3;
myStructDef.field[1].dimLength[0] = 2;
myStructDef.field[1].dimLength[1] = 3;
myStructDef.field[1].dimLength[2] = 4;
sprintf(myStructDef.field[1].name, "3D_int_array");

myStructDef.field[2].type = &FTI_LONG;
myStructDef.field[2].offset = F_OFFSET(myStruct, myLong);
myStructDef.field[2].rank = 1;
myStructDef.field[2].dimLength[0] = 1;
sprintf(myStructDef.field[2].name, "my_long");
```
#### Graphical representation of FTIT_complexType myStructDef:
![FTIT_complexType](https://github.com/leobago/fti/blob/hdf5support/doc/FTIT_complexType.png)
  
#### Differences between Init vs InitWithNames and Protect vs ProtectWithNames:
```C
struct myStruct example;
sprintf(example.myChars, "simplestr");
int i, j, k;
for (i = 0; i < 2; i++)
    for (j = 0; j < 3; j++)
        for(k = 0; k < 4; k++)
           example.intArray3D[i][j][k] = 100 * i  + 10 * j + k;
example.myLong = 1234560;
```
##### Init and protect without names:

```C
FTIT_type myStructInfo;
FTI_InitComplexType(&myStructInfo , &myStructDef);
FTI_Protect(1, &example, 1, myStructInfo);
```

OUTPUT:
```diff
HDF5 "Type0.h5" {
GROUP "/" {
   GROUP "dataset" {
      DATASET "Dataset_1" {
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
         H5T_ARRAY { [10] H5T_STD_I8LE } "T0";
         H5T_ARRAY { [2][3][4] H5T_STD_I32LE } "T1";
         H5T_STD_I64LE "T2";
      }
   }
}
}
```

##### Init with names, protect without name:

```C
FTIT_type myStructInfo;
FTI_InitComplexTypeWithNames(&myStructInfo , &myStructDef);
FTI_Protect(1, &example, 1, myStructInfo);
```

OUTPUT:
```diff
HDF5 "Type1.h5" {
GROUP "/" {
   GROUP "dataset" {
      DATASET "Dataset_1" {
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
##### Init and protect with names:

```C
FTIT_type myStructInfo;
FTI_InitComplexTypeWithNames(&myStructInfo , &myStructDef);
FTI_ProtectWithName(1, &example, 1, myStructInfo, "example");
```

OUTPUT:
```diff
HDF5 "Type2.h5" {
GROUP "/" {
   GROUP "dataset" {
+      DATASET "example" {
+         DATATYPE  "/datatype/my_complex_struct"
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
+      DATATYPE "my_complex_struct" H5T_COMPOUND {
+         H5T_ARRAY { [10] H5T_STD_I8LE } "my_sweet_chars";
+         H5T_ARRAY { [2][3][4] H5T_STD_I32LE } "3D_int_array";
+         H5T_STD_I64LE "my_long";
      }
   }
}
}
```
##### Init without names, protect with name:

```C
FTIT_type myStructInfo;
FTI_InitComplexTypeWithNames(&myStructInfo , &myStructDef);
FTI_ProtectWithName(1, &example, 1, myStructInfo, "example");
```

OUTPUT:
```diff
HDF5 "Type3.h5" {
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
         H5T_ARRAY { [10] H5T_STD_I8LE } "T0";
         H5T_ARRAY { [2][3][4] H5T_STD_I32LE } "T1";
         H5T_STD_I64LE "T2";
      }
   }
}
}
```