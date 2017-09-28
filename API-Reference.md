[FTI Datatypes](API-Reference#fti-datatypes)     
[FTI Constants](API-Reference#fti-constants)   
[FTI_Init](API-Reference#fti_init)   
[FTI_InitType](API-Reference#fti_inittype)   
[FTI_Protect](API-Reference#fti_protect)   
[FTI_Checkpoint](API-Reference#fti_checkpoint)   
[FTI_Status](API-Reference#fti_status)
[FTI_Recover](API-Reference#fti_recover)   
[FTI_Snapshot](API-Reference#fti_snapshot)   
[FTI_Finalize](API-Reference#fti_finalize)    
   
## FTI Datatypes and Constants
### FTI Datatypes  

[:arrow_up: Top](api-reference)  

`FTI_CHAR` : FTI data type for chars  
`FTI_SHRT` : FTI data type for short integers.  
`FTI_INTG` : FTI data type for integers.  
`FTI_LONG` : FTI data type for long integers.  
`FTI_UCHR` : FTI data type for unsigned chars.  
`FTI_USHT` : FTI data type for unsigned short integers.  
`FTI_UINT` : FTI data type for unsigned integers.  
`FTI_ULNG` : FTI data type for unsigned long integers.  
`FTI_SFLT` : FTI data type for single floating point.  
`FTI_DBLE` : FTI data type for double floating point.  
`FTI_LDBE` : FTI data type for long double floating point.  
   
### FTI Constants

[:arrow_up: Top](api-reference)  

`FTI_BUFS` : 256  
`FTI_DONE` : 1  
`FTI_SCES` : 0  
`FTI_NSCS` : -1  

---------------------------------

### FTI_Init  

[:arrow_up: Top](api-reference)  

> * Reads configuration file.  
> * Creates checkpoint directories.  
> * Detects topology of the system.  
> * Regenerates data upon recovery.  

**DEFINITION**  
```C
int FTI_Init ( char * configFile , MPI_Comm globalComm )
```
**INPUT**  

| Variable             |       What for?                          |
| -------------------- | ---------------------------------------- |
| <code><b>char *</b> configFile</code>    | Path to the config file                  | 
| <code><b>MPI_Comm</b> globalComm</code>  | MPI communicator used for the execution  |

**OUTPUT**  

| Value             |       Reason                          |
| -------------------- | ---------------------------------------- |
| <code><b>FTI_SCES</b></code>    | Success                  | 
| <code><b>FTI_NSCS</b></code>  | No Success   |

**DESCRIPTION**

This function initializes the FTI context. It should be called before other FTI
functions, right after MPI initialization.

**EXAMPLE**

```C
int main ( int argc , char **argv ) {
    MPI_Init (&argc , &argv );
    char *path = "config.fti"; // config file path
    FTI_Init ( path , MPI_COMM_WORLD );
.
.
.
    return 0;
}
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
| <code><b>FTIT_type *</b> type</code>    | The data type to be initialized    | 
| <code><b>int</b> size</code>  | The size of the data type to be initialized  |

**OUTPUT**  

| Value             |       Reason                          |
| -------------------- | ---------------------------------------- |
| <code><b>FTI_SCES</b></code>    | Success                  | 

**DESCRIPTION**

This function initializes a data type. A variable’s type which isn’t defined by default by FTI (see: [FTI Datatypes](API-Reference#fti-datatypes)) should be added using this function before adding this variable to protected variables.

**EXAMPLE**

```C
typedef struct A {
    int a;
    int b;
} A;
FTIT_type structAinfo ;
FTI_InitType (& structAinfo , 2 * sizeof ( int ));
```
---------------------------------

### FTI_Protect  

[:arrow_up: Top](api-reference)  

> * Stores metadata concerning the variable to protect.

**DEFINITION**  
```C
int FTI_Protect ( int id, void *ptr, long count, FTIT_type type )
```
**INPUT**  





| Variable             |       What for?                          |
| -------------------- | ---------------------------------------- |
| <code><b>int</b> id</code>    | Unique ID of the variable to protect    | 
| <code><b>void *</b> ptr</code>  | Pointer to memory address of variable  |
| <code><b>long</b> count</code>  | Number of elements at memory address  |
| <code><b>FTIT_type</b> type</code>  | FTI data type of variable to protect  |

**OUTPUT**  

| Value             |       Reason                          |
| -------------------- | ---------------------------------------- |
| <code><b>FTI_SCES</b></code>    | Success                  | 
| <code><b>exit(1)</b></code>    | Number of protected variables is \> `FTI_BUFS`   | 

**DESCRIPTION**

This function initializes a data type. A variable’s type which isn’t defined by default by FTI (see: [FTI Datatypes](API-Reference#fti-datatypes)) should be added using this function before adding this variable to protected variables.

**EXAMPLE**

```C
typedef struct A {
    int a;
    int b;
} A;
FTIT_type structAinfo ;
FTI_InitType (& structAinfo , 2 * sizeof ( int ));
```


