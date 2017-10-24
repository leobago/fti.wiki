[FTI Datatypes](API-Reference#fti-datatypes)     
[FTI Constants](API-Reference#fti-constants)   
[FTI_Init](API-Reference#fti_init)   
[FTI_InitType](API-Reference#fti_inittype)   
[FTI_Protect](API-Reference#fti_protect)   
[FTI_GetStoredSize](API-Reference#fti_getstoredsize)   
[FTI_Realloc](API-Reference#fti_realloc)   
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
| <code><b>FTI_NREC</b></code>  | FTI couldn't recover ckpt files, no recovery possible   |

**DESCRIPTION**

This function initializes the FTI context. It should be called before other FTI
functions, right after MPI initialization.

**EXAMPLE**

```C
int main ( int argc , char **argv ) {
    MPI_Init (&argc , &argv );
    char *path = "config.fti"; // config file path
    int res = FTI_Init ( path , MPI_COMM_WORLD );
    if (res == FTI_NREC) {
        printf("Recovery not possible, terminating...");
        FTI_Finalize();
        MPI_Finalize();
        return 1;
    }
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
  
This function should be used to add data structure to the list of protected
variables. This list of structures is the data that will be stored during a
checkpoint and loaded during a recovery. It resets the dataset with given
id if it was already previously registered. When size of a variable changes
during execution it should be updated using this function before next check-
point to properly store data.  
  
**EXAMPLE**
  
```C
int A;
float *B = malloc (sizeof(float) * 10) ;
FTI_Protect(1, &A, 1, FTI_INTG );
FTI_Protect(2, B, 10, FTI_SFLT );
// changing B size
B = realloc(B, sizeof(float) * 20) ;
// updating B size in protected list
FTI_Protect(2, B, 20, FTI_SFLT);
```
---------------------------------

### FTI_GetStoredSize  

[:arrow_up: Top](api-reference)  

> * Returns size saved in metadata of variable

**DEFINITION**  
  
```C
long FTI_GetStoredSize ( int id )
```
  
**INPUT**    

  
| Variable             |       What for?                          |
| -------------------- | ---------------------------------------- |
| <code><b>int</b> id</code>    | ID of the variable to get size from metadata    | 

**OUTPUT**  

| Value             |       Reason                          |
| -------------------- | ---------------------------------------- |
| <code><b>long</b></code>    | Size of a variable on success      | 
| <code><b>0</b></code>    | Failure      | 

**DESCRIPTION**  
  
This function returns size of variable of given ID that is saved in metadata.
This may be different from size of variable that is in the program. If this
function is called when recovery it returns size from metadata file, if it's
called after checkpoint it returns size saved in temporary metadata. If there
is no size saved in metadata it returns 0.  
  
**EXAMPLE**
  
```C
...
long* array = calloc(arraySize, sizeof(long));
FTI_Protect(1, array, arraySize, FTI_LONG);
if (FTI_Status() != 0) {
    long arraySizeInBytes = FTI_GetStoredSize(1);
    if (arraySizeInBytes == 0) {
            printf("No stored size in metadata!\n");
            return GETSTOREDSIZE_FAILED;
    }
    array = realloc(array, arraySizeInBytes);
    int res = FTI_Recover();
    if (res != 0) {
        printf("Recovery failed!\n");
        return RECOVERY_FAILED;
    }
    //update arraySize
    arraySize = arraySizeInBytes / sizeof(long);
}
for (i = 0; i < max; i++) {
    if (i % CKTP_STEP) {
        //update FTI array size information
        FTI_Protect(1, array, arraySize, FTI_LONG);
        int res = FTI_Checkpoint((i % CKTP_STEP) + 1, 1);
        if (res != FTI_DONE) {
            printf("Checkpoint failed!.\n");
            return CHECKPOINT_FAILED;
        }
    }
    ...
    //add element to array
    arraySize += 1;
    array = realloc(array, arraySize * sizeof(long));
}
...
```
---------------------------------

### FTI_Realloc  

[:arrow_up: Top](api-reference)  

> Reallocates dataset to last checkpoint size.

**DEFINITION**  
  
```C
void* FTI_Realloc ( int id, void* ptr )
```
  
**INPUT**    

  
| Variable             |       What for?                          |
| -------------------- | ---------------------------------------- |
| <code><b>int</b> id</code>    | ID of the variable to reallocate memory   | 
| <code><b>void *</b> ptr</code>  | Pointer to memory address of variable  |

**OUTPUT**  

| Value             |       Reason                          |
| -------------------- | ---------------------------------------- |
| <code><b>void* </b></code>    | Pointer to realocated data on success          | 
| <code><b>NULL</b></code>    | Failure   | 

**DESCRIPTION**  
  
This function loads the checkpoint data size from the metadata
file, reallocates memory at given pointer and updates data size information. 
  
**EXAMPLE**
  
```C
...
FTI_Protect(1, &arraySize, 1, FTI_INTG);
long* array = calloc(arraySize, sizeof(long));
FTI_Protect(2, array, arraySize, FTI_LONG);
if (FTI_Status() != 0) {
    array = FTI_Realloc(2, array);
    if (array == NULL) {
            printf("Reallocation failed!\n");
            return REALLOC_FAILED;
    }

    int res = FTI_Recover();
    if (res != 0) {
        printf("Recovery failed!\n");
        return RECOVERY_FAILED;
    }
}
for (i = 0; i < max; i++) {
    if (i % CKTP_STEP) {
        //update FTI array size information
        FTI_Protect(2, array, arraySize, FTI_LONG);
        int res = FTI_Checkpoint((i % CKTP_STEP) + 1, 1);
        if (res != FTI_DONE) {
            printf("Checkpoint failed!.\n");
            return CHECKPOINT_FAILED;
        }
    }
    ...
    //add element to array
    arraySize += 1;
    array = realloc(array, arraySize * sizeof(long));
}
...

```
---------------------------------

### FTI_Checkpoint  

[:arrow_up: Top](api-reference)  

> * Writes values of protected runtime variables to a checkpoint file of requested level.  
  
**DEFINITION**  
  
```C
int FTI_Checkpoint( int id, int level )
```
  
**INPUT**    

  
| Variable             |       What for?                          |
| -------------------- | ---------------------------------------- |
| <code><b>int</b> id</code>    | Unique checkpoint ID  | 
| <code><b>int</b> level</code>  | Checkpoint level (1=L1, 2=L2, 3=L3, 4=L4) |

**OUTPUT**  

| Value             |       Reason                          |
| -------------------- | ---------------------------------------- |
| <code><b>FTI_DONE</b></code>    | Success   | 
| <code><b>FTI_NSCS</b></code>    | Failure   | 

**DESCRIPTION**  
  
This function is used to store current values of protected variables into a
checkpoint file. Depending on the checkpoint level file is stored in local,
partner node or global directory. Checkpoint’s id must be different from 0.  
  
**EXAMPLE**
  
```C
int i;
for (i = 0; i < 100; i ++) {
    if (i % 10 == 0) {
        FTI_Checkpoint ( i /10 + 1, 1) ;
    }
.
. // some computations
.
}
```
---------------------------------

### FTI_Status  

[:arrow_up: Top](api-reference)  

> * Returns the current status of the recovery flag.   
  
**DEFINITION**  
  
```C
int FTI_Status()
```
  
**OUTPUT**  

| Value             |       Reason                          |
| -------------------- | ---------------------------------------- |
| <pre><code><b>int</b> 0</code></pre>    | No checkpoints taken yet or recovered successfully | 
| <pre><code><b>int</b> 1</code></pre>    | At least one checkpoint is taken. If execution fails, the next start will be a restart   | 
| <pre><code><b>int</b> 2</code></pre>    | The execution is a restart from checkpoint level L4 and `keep_last_checkpoint` was enabled during the last execution  | 

**DESCRIPTION**  
  
This function returns the current status of the recovery flag.  
  
**EXAMPLE**
  
```C
if ( FTI_Status () != 0) {
    .
    . // this section will be executed during restart
    .
}
```
---------------------------------

### FTI_Recover  

[:arrow_up: Top](api-reference)  

> * Loads checkpoint data from the checkpoint file and initializes the runtime variables of the execution.   
  
**DEFINITION**  
  
```C
int FTI_Recover()
```
  
**OUTPUT**  

| Value             |       Reason                          |
| -------------------- | ---------------------------------------- |
| <code><b>FTI_SCES</b></code>    | Success | 
| <code><b>FTI_NSCS</b></code>    | Failure | 

**DESCRIPTION**  
 
This function loads the checkpoint data from the checkpoint file and it up-
dates some basic checkpoint information. It should be called after initial-
ization of protected variables after a failure. If a variable changes it’s size
during execution it must have the latest size before Recover. The easiest
way to do so is to add size of variable as another variable to protected list,
and then call Recover twice. First to recover size of variable. Second to
recover variable’s data (after an update of protected list).  
  
**EXAMPLE**
 
Basic example:
```C
if ( FTI_Status() == 1 ) {
    Recover() ;
}
```  
  
Example if a variable changes its size during execution:  
```C
int *A;
int Asize ;
.
.
.
if ( FTI_Status() != 0 ) {
    FTI_Recover(); // to recover size of variable
    A = realloc( A, sizeof(int)*Asize ) ;
    // updating protected list
    FTI_Protect( 2, buf, Asize, FTI_INTG );
    FTI_Recover(); // to recover variable A
}
```
---------------------------------

### FTI_Snapshot  

[:arrow_up: Top](api-reference)  

> * Loads checkpoint data and initializes runtime variables upon recovery.  
> * Writes multilevel checkpoints regarding their requested frequencies.   
  
**DEFINITION**  
  
```C
int FTI_Snapshot()
```
  
**OUTPUT**  

| Value             |       Reason                          |
| -------------------- | ---------------------------------------- |
| <code><b>FTI_SCES</b></code>    | Successfull call (without checkpointing) or if recovery successful | 
| <code><b>FTI_NSCS</b></code>    | Failure of `FTI_Checkpoint` | 
| <code><b>FTI_DONE</b></code>    | Success of `FTI_Checkpoint` | 
| <code><b>exit(1)</b></code>     | Failure on recovery | 

**DESCRIPTION**  
  
This function loads the checkpoint data from the checkpoint file in case of
restart. Otherwise, it checks if the current iteration requires checkpointing
(see e.g.: [ckpt_L1](Configuration#ckpt_l1)) and performs a checkpoint if needed (internal call to `FTI_Checkpoint`). Should be called after
initialization of protected variables.
  
**EXAMPLE**
 
```C
int res = Snapshot();
if ( res == FTI_SCES ) {
    .
    . // executed after successful recover
    . // or when checkpoint is not required
}
else { // res == FTI_DONE
    .
    . // executed after successful checkpointing
    .
}
```
---------------------------------

### FTI_Finalize  

[:arrow_up: Top](api-reference)  

> * Frees the allocated memory.  
> * Communicates the end of the execution to dedicated threads.  
> * Cleans checkpoints and metadata.  
  
**DEFINITION**  
  
```C
int FTI_Finalize()
```
  
**OUTPUT**  

| Value             |       Reason                          |
| -------------------- | ---------------------------------------- |
| <code><b>FTI_SCES</b></code>    | For application process | 
| <code><b>exit(0)</b></code>     | For FTI process | 

**DESCRIPTION**  
 
This function notifies the FTI processes that the execution is over, frees
some data structures and it closes. If this function is not called on the end
of the program the FTI processes will never finish (deadlock). Should be
called before `MPI_Finalize()`.
  
**EXAMPLE**
 
```C
int main ( int argc , char ** argv ) {
    .
    .
    .
    FTI_Finalize () ;
    MPI_Finalize () ;
    return 0;
}
```


