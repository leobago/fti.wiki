In this page we present a tutorial of FTI. 

## Installation 

1. Create FTI directory
>mkdir FTI
>cd FTI
2. Create Installation Directory
>> mkdir install-fti
3. Set enviromental variable to installation path
>> FTI\_INSTALL\_DIR=$PWD/install-fti
4. Download FTI.
> git clone https://github.com/leobago/fti 
5. Change into base directory
>cd fti
6. Set Enviroment Variable to FTI root
>FTI\_ROOT=$PWD

## Configure and Install
1. Create build directory and change into it
```bash
mkdir build
cd build
```
2. Build FTI
```bash
cmake -DCMAKE\_INSTALL\_PREFIX:PATH=$(FTI\_INSTALL\_DIR) -DENABLE\_TUTORIAL=1 ..
make
make install
```

The flag -DENABLE\_TUTORIAL=1 besides building FTI, will also build the tutorial files

##Executables tutorial source code and fti library files
The library is installed at the $FTI\_INSTALL\_DIR the source code of the FTI library is in ${FTI\_ROOT}/src and the source code of the tutorial is under ${FTI\_ROOT}/tutorial. 

