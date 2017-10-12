# List of applications integrated with FTI
[CoMD](Aplications-integrated-with-FTI#CoMD)  
 
## CoMD 
[:arrow_up: Top](Applications-integrated-with-FTI)  
Classical molecular dynamics proxy application.

### File changes
Integrating FTI in CoMD took only addition of ~60 lines of code in 2 files. All occurrences of `MPI_COMM_WORLD` changed to `FTI_COMM_WORLD` except `FTI_Init("config.fti", MPI_COMM_WORLD);`
```C
File: src-mpi/CoMD.c
102:    int i = 1;
103:    FTI_Protect(i++, sim->boxes->nAtoms, sim->boxes->nTotalBoxes, FTI_INTG);
104: 
105:    FTIT_type RealTInfo;
106:    FTI_InitType(&RealTInfo, sizeof(real_t));
107:    FTIT_type Real3Info;
108:    FTI_InitType(&Real3Info, sizeof(real3));
109:    int maxTotalAtoms = MAXATOMS * (sim->boxes->nTotalBoxes);
110: 
111:    FTI_Protect(i++, sim->atoms->gid, maxTotalAtoms, FTI_INTG);
112:    FTI_Protect(i++, sim->atoms->iSpecies, maxTotalAtoms, FTI_INTG);
113:    FTI_Protect(i++, sim->atoms->r, maxTotalAtoms, Real3Info);
114:    FTI_Protect(i++, sim->atoms->p, maxTotalAtoms, Real3Info);
115:    FTI_Protect(i++, sim->atoms->f, maxTotalAtoms, Real3Info);
116: 
117:    int iStep = 0;
118:    FTI_Protect(i++, &iStep, 1, FTI_INTG);
119: 
120:    if (FTI_Status() != 0) {
121:        int res = FTI_Recover();
122:        if (res != 0) {
123:            printf("\tRecovery failed! FTI_Recover returned %d.\n", res);
124:        }
125:    }
---
139:    profileStart(loopTimer);
140:    for (; iStep<nSteps;)
141:    {
142:       startTimer(commReduceTimer);
143:       sumAtoms(sim);
144:       stopTimer(commReduceTimer);
145: 
146:       printThings(sim, iStep, getElapsedTime(timestepTimer));
147: 
148:       startTimer(timestepTimer);
149:       timestep(sim, printRate, sim->dt);
150:       stopTimer(timestepTimer);
151: 
152:       iStep += printRate;
153:       int res = FTI_Checkpoint(iStep, 1);
154:       if (res != FTI_DONE) {
155:             printf("\tCheckpoint failed! FTI_Checkpoint returned %d.\n", res);
156:       }
157:    }
158:    profileStop(loopTimer);
```
```C
File: src-mpi/parallel.c
64: void initParallel(int* argc, char*** argv)
65: {
66: #ifdef DO_MPI
67:    MPI_Init(argc, argv);
68:    FTI_Init("config.fti", MPI_COMM_WORLD);
69:    MPI_Comm_rank(MPI_COMM_WORLD, &myRank);
70:    MPI_Comm_size(MPI_COMM_WORLD, &nRanks);
71: #endif
72: }
73: 
74: void destroyParallel()
75: {
76: #ifdef DO_MPI
77:    FTI_Finalize();
78:    MPI_Finalize();
79: #endif
80: }
```
### Results
#### Log of run without FTI integrated.
```bash
===============================================================================
                   Poznan Supercomputing and Networking Center
                               eagle.man.poznan.pl
===============================================================================
-------------------------------------------------------------------------------
Start of calculations [pon, 9 paź 2017, 12:57:49 CEST]
-------------------------------------------------------------------------------
Support:        support-hpc@man.poznan.pl
-------------------------------------------------------------------------------
Mon Oct  9 12:57:53 2017: Starting Initialization
Mini-Application Name    : CoMD-mpi
Mini-Application Version : 1.1
Platform:
  hostname: e0026
  kernel name: 'Linux'
  kernel release: '3.10.105-1.el6.elrepo.x86_64'
  processor: 'x86_64'
Build:
  CC: '/opt/exp_soft/local/generic/openmpi/1.10.2-1_gcc482/bin/mpicc'
  compiler version: 'gcc (GCC) 4.8.2 20140120 (Red Hat 4.8.2-14)'
  CFLAGS: '-std=c99 -DDOUBLE -DDO_MPI -g -O5  -I/home/users/ksiero1/fti/include/ '
  LDFLAGS: '-L/home/users/ksiero1/fti/lib/ -lm -lcrypto'
  using MPI: true
  Threading: none
  Double Precision: true
Run Date/Time: 2017-10-09, 12:57:53
Command Line Parameters:
  doeam: 0
  potDir: pots
  potName: Cu_u6.eam
  potType: funcfl
  nx: 800
  ny: 800
  nz: 800
  xproc: 8
  yproc: 8
  zproc: 8
  Lattice constant: -1 Angstroms
  nSteps: 100
  printRate: 10
  Time step: 1 fs
  Initial Temperature: 600 K
  Initial Delta: 0 Angstroms
Simulation data: 
  Total atoms        : 2048000000
  Min global bounds  : [   0.0000000000,   0.0000000000,   0.0000000000 ]
  Max global bounds  : [ 2892.0000000000, 2892.0000000000, 2892.0000000000 ]
Decomposition data: 
  Processors         :      8,     8,     8
  Local boxes        :     62,    62,    62 =   238328
  Box size           : [   5.8306451613,   5.8306451613,   5.8306451613 ]
  Box factor         : [   1.0074548875,   1.0074548875,   1.0074548875 ] 
  Max Link Cell Occupancy: 32 of 64
Potential data: 
  Potential type   : Lennard-Jones
  Species name     : Cu
  Atomic number    : 29
  Mass             : 63.55 amu
  Lattice Type     : FCC
  Lattice spacing  : 3.615 Angstroms
  Cutoff           : 5.7875 Angstroms
  Epsilon          : 0.167 eV
  Sigma            : 2.315 Angstroms
Memory data: 
  Intrinsic atom footprint =   88 B/atom 
  Total atom footprint     = -157.000 MB (335.69 MB/node)
  Link cell atom footprint = 1280.082 MB/node
  Link cell atom footprint = 1408.000 MB/node (including halo cell data
Initial energy : -1.166063303598, atom count : 2048000000 
Mon Oct  9 12:58:06 2017: Initialization Finished
Mon Oct  9 12:58:06 2017: Starting simulation
#                                                                                         Performance
#  Loop   Time(fs)       Total Energy   Potential Energy     Kinetic Energy  Temperature   (us/atom)     # Atoms
      0       0.00    -1.166063303598    -1.243619295198     0.077555991600     600.0000     0.0000   2048000000
     10      10.00    -1.166059649733    -1.233151964368     0.067092314635     519.0494     2.3384   2048000000
     20      20.00    -1.166048425247    -1.208164731096     0.042116305849     325.8263     2.4122   2048000000
     30      30.00    -1.166037572103    -1.186566075400     0.020528503297     158.8156     2.4182   2048000000
     40      40.00    -1.166042088520    -1.183621872290     0.017579783770     136.0033     2.4197   2048000000
     50      50.00    -1.166051685771    -1.193725983586     0.027674297815     214.0979     2.4213   2048000000
     60      60.00    -1.166054644001    -1.202677534791     0.036622890790     283.3274     2.4201   2048000000
     70      70.00    -1.166052134038    -1.204922829363     0.038870695326     300.7172     2.4207   2048000000
     80      80.00    -1.166048793793    -1.203643980438     0.037595186645     290.8494     2.4198   2048000000
     90      90.00    -1.166048002607    -1.203830919192     0.037782916585     292.3017     2.4193   2048000000
    100     100.00    -1.166049790544    -1.206871500823     0.040821710279     315.8109     2.4176   2048000000
Mon Oct  9 13:14:11 2017: Ending simulation
Simulation Validation:
  Initial energy  : -1.166063303598
  Final energy    : -1.166049790544
  eFinal/eInitial : 0.999988
  Final atom count : 2048000000, no atoms lost
Timings for Rank 0
        Timer        # Calls    Avg/Call (s)   Total (s)    % Loop
___________________________________________________________________
total                      1     977.2662      977.2662      101.34
loop                       1     964.3040      964.3040      100.00
timestep                  10      96.4285      964.2854      100.00
  position               100       0.1001       10.0087        1.04
  velocity               200       0.1025       20.5055        2.13
  redistribute           101       1.2731      128.5869       13.33
    atomHalo             101       0.9613       97.0902       10.07
  force                  101       7.8922      797.1134       82.66
commHalo                 303       0.3041       92.1548        9.56
commReduce                39       0.4388       17.1143        1.77
Timing Statistics Across 512 Ranks:
        Timer        Rank: Min(s)       Rank: Max(s)      Avg(s)    Stdev(s)
_____________________________________________________________________________
total               51:  977.2630     140:  977.2672    977.2650      0.0012
loop                67:  964.3023     104:  964.3043    964.3033      0.0008
timestep            51:  964.2738     463:  964.2999    964.2841      0.0061
  position          49:    4.5466     373:   16.3177     11.2964      3.3782
  velocity           3:    7.8438     329:   29.0049     20.1119      6.3239
  redistribute      51:   53.6754     481:  168.3860    127.0497     17.6334
    atomHalo        51:   24.1044     481:  142.1157     94.3223     21.2231
  force            323:  775.9471      51:  905.1509    795.6917      9.6434
commHalo            51:   19.3264     481:  137.4904     89.3663     21.3808
commReduce          51:    2.8272     339:   27.7147     19.1658      4.1010
---------------------------------------------------
 Average atom update rate:       2.41 us/atom/task
---------------------------------------------------
---------------------------------------------------
 Average all atom update rate:   0.00 us/atom
---------------------------------------------------
---------------------------------------------------
 Average atom rate:            212.39 atoms/us
---------------------------------------------------
Mon Oct  9 13:14:11 2017: CoMD Ending
-------------------------------------------------------------------------------
End of calculations [pon, 9 paź 2017, 13:14:11 CEST].
-------------------------------------------------------------------------------
```
#### Log of run with FTI integrated.

```bash
===============================================================================
                   Poznan Supercomputing and Networking Center
                               eagle.man.poznan.pl
===============================================================================
-------------------------------------------------------------------------------
Start of calculations [pon, 9 paź 2017, 12:14:02 CEST]
-------------------------------------------------------------------------------
Support:        support-hpc@man.poznan.pl
-------------------------------------------------------------------------------
[ FTI  Information ] : Reading FTI configuration file (/home/users/ksiero1/CoMD/bin/config.fti)... 
[ FTI  Information ] : The execution ID is: 2017-10-09_12-14-07 
[ FTI  Information ] : Selected Ckpt I/O is POSIX 
[ FTI  Information ] : FTI has been initialized. 
Mon Oct  9 12:14:08 2017: Starting Initialization
Mini-Application Name    : CoMD-mpi
Mini-Application Version : 1.1
Platform:
  hostname: e0026
  kernel name: 'Linux'
  kernel release: '3.10.105-1.el6.elrepo.x86_64'
  processor: 'x86_64'
Build:
  CC: '/opt/exp_soft/local/generic/openmpi/1.10.2-1_gcc482/bin/mpicc'
  compiler version: 'gcc (GCC) 4.8.2 20140120 (Red Hat 4.8.2-14)'
  CFLAGS: '-std=c99 -DDOUBLE -DDO_MPI -g -O5  -I/home/users/ksiero1/fti/include/ '
  LDFLAGS: '-L/home/users/ksiero1/fti/lib/ -lm -lcrypto'
  using MPI: true
  Threading: none
  Double Precision: true
Run Date/Time: 2017-10-09, 12:14:08
Command Line Parameters:
  doeam: 0
  potDir: pots
  potName: Cu_u6.eam
  potType: funcfl
  nx: 800
  ny: 800
  nz: 800
  xproc: 8
  yproc: 8
  zproc: 8
  Lattice constant: -1 Angstroms
  nSteps: 100
  printRate: 10
  Time step: 1 fs
  Initial Temperature: 600 K
  Initial Delta: 0 Angstroms
[ FTI  Information ] : Variable ID 1 to protect. Current ckpt. size per rank is 1.00MB. 
[ FTI  Information ] : Variable ID 2 to protect. Current ckpt. size per rank is 65.00MB. 
[ FTI  Information ] : Variable ID 3 to protect. Current ckpt. size per rank is 129.00MB. 
[ FTI  Information ] : Variable ID 4 to protect. Current ckpt. size per rank is 513.00MB. 
[ FTI  Information ] : Variable ID 5 to protect. Current ckpt. size per rank is 897.00MB. 
[ FTI  Information ] : Variable ID 6 to protect. Current ckpt. size per rank is 1281.00MB. 
[ FTI  Information ] : Variable ID 7 to protect. Current ckpt. size per rank is 1281.00MB. 
Simulation data: 
  Total atoms        : 2048000000
  Min global bounds  : [   0.0000000000,   0.0000000000,   0.0000000000 ]
  Max global bounds  : [ 2892.0000000000, 2892.0000000000, 2892.0000000000 ]
Decomposition data: 
  Processors         :      8,     8,     8
  Local boxes        :     62,    62,    62 =   238328
  Box size           : [   5.8306451613,   5.8306451613,   5.8306451613 ]
  Box factor         : [   1.0074548875,   1.0074548875,   1.0074548875 ] 
  Max Link Cell Occupancy: 32 of 64
Potential data: 
  Potential type   : Lennard-Jones
  Species name     : Cu
  Atomic number    : 29
  Mass             : 63.55 amu
  Lattice Type     : FCC
  Lattice spacing  : 3.615 Angstroms
  Cutoff           : 5.7875 Angstroms
  Epsilon          : 0.167 eV
  Sigma            : 2.315 Angstroms
Memory data: 
  Intrinsic atom footprint =   88 B/atom 
  Total atom footprint     = -157.000 MB (335.69 MB/node)
  Link cell atom footprint = 1280.082 MB/node
  Link cell atom footprint = 1408.000 MB/node (including halo cell data
Initial energy : -1.166063303598, atom count : 2048000000 
Mon Oct  9 12:14:21 2017: Initialization Finished
Mon Oct  9 12:14:21 2017: Starting simulation
#                                                                                         Performance
#  Loop   Time(fs)       Total Energy   Potential Energy     Kinetic Energy  Temperature   (us/atom)     # Atoms
      0       0.00    -1.166063303598    -1.243619295198     0.077555991600     600.0000     0.0000   2048000000
[ FTI  Information ] : Post-checkpoint took 1.77 sec. (Pt:1.75s, Cl:0.02s) 
[ FTI  Information ] : Ckpt. ID 10 (L1) (1281.00 MB/proc) taken in 35.45 sec. (Wt:0.00s, Wr:33.68s, Ps:1.77s) 
     10      10.00    -1.166059649733    -1.233151964368     0.067092314635     519.0494     2.4020   2048000000
[ FTI  Information ] : Post-checkpoint took 0.53 sec. (Pt:0.39s, Cl:0.14s) 
[ FTI  Information ] : Ckpt. ID 20 (L1) (1281.00 MB/proc) taken in 38.83 sec. (Wt:0.00s, Wr:38.30s, Ps:0.53s) 
     20      20.00    -1.166048425247    -1.208164731096     0.042116305849     325.8263     2.4509   2048000000
[ FTI  Information ] : Post-checkpoint took 3.89 sec. (Pt:2.76s, Cl:1.13s) 
[ FTI  Information ] : Ckpt. ID 30 (L1) (1281.00 MB/proc) taken in 38.64 sec. (Wt:0.00s, Wr:34.75s, Ps:3.89s) 
     30      30.00    -1.166037572103    -1.186566075400     0.020528503297     158.8156     2.5215   2048000000
[ FTI  Information ] : Post-checkpoint took 3.57 sec. (Pt:2.95s, Cl:0.62s) 
[ FTI  Information ] : Ckpt. ID 40 (L1) (1281.00 MB/proc) taken in 40.21 sec. (Wt:0.00s, Wr:36.63s, Ps:3.57s) 
     40      40.00    -1.166042088520    -1.183621872290     0.017579783770     136.0033     2.2746   2048000000
[ FTI  Information ] : Post-checkpoint took 3.71 sec. (Pt:3.30s, Cl:0.41s) 
[ FTI  Information ] : Ckpt. ID 50 (L1) (1281.00 MB/proc) taken in 38.81 sec. (Wt:0.00s, Wr:35.10s, Ps:3.71s) 
     50      50.00    -1.166051685771    -1.193725983586     0.027674297815     214.0979     2.2883   2048000000
[ FTI  Information ] : Post-checkpoint took 2.26 sec. (Pt:1.76s, Cl:0.50s) 
[ FTI  Information ] : Ckpt. ID 60 (L1) (1281.00 MB/proc) taken in 38.06 sec. (Wt:0.00s, Wr:35.80s, Ps:2.26s) 
     60      60.00    -1.166054644001    -1.202677534791     0.036622890790     283.3274     2.3185   2048000000
[ FTI  Information ] : Post-checkpoint took 1.11 sec. (Pt:0.23s, Cl:0.87s) 
[ FTI  Information ] : Ckpt. ID 70 (L1) (1281.00 MB/proc) taken in 43.70 sec. (Wt:0.00s, Wr:42.59s, Ps:1.11s) 
--------------------------------------------------------------------------
mpirun has exited due to process rank 416 with PID 0 on
node e0769 exiting improperly. There are three reasons this could occur:
1. this process did not call "init" before exiting, but others in
the job did. This can cause a job to hang indefinitely while it waits
for all processes to call "init". By rule, if one process calls "init",
then ALL processes must call "init" prior to termination.
2. this process called "init", but exited without calling "finalize".
By rule, all processes that call "init" MUST call "finalize" prior to
exiting or it will be considered an "abnormal termination"
3. this process called "MPI_Abort" or "orte_abort" and the mca parameter
orte_create_session_dirs is set to false. In this case, the run-time cannot
detect that the abort call was an abnormal termination. Hence, the only
error message you will receive is this one.
This may have caused other processes in the application to be
terminated by signals sent by mpirun (as reported here).
You can avoid this message by specifying -quiet on the mpirun command line.
--------------------------------------------------------------------------
[ FTI  Information ] : Reading FTI configuration file (/home/users/ksiero1/CoMD/bin/config.fti)... 
[ FTI  Information ] : This is a restart. The execution ID is: 2017-10-09_12-14-07 
[ FTI  Information ] : Selected Ckpt I/O is POSIX 
[ FTI  Information ] : Recovering successfully from level 1. 
[ FTI  Information ] : FTI has been initialized. 
Mon Oct  9 12:30:09 2017: Starting Initialization
Mini-Application Name    : CoMD-mpi
Mini-Application Version : 1.1
Platform:
  hostname: e0026
  kernel name: 'Linux'
  kernel release: '3.10.105-1.el6.elrepo.x86_64'
  processor: 'x86_64'
Build:
  CC: '/opt/exp_soft/local/generic/openmpi/1.10.2-1_gcc482/bin/mpicc'
  compiler version: 'gcc (GCC) 4.8.2 20140120 (Red Hat 4.8.2-14)'
  CFLAGS: '-std=c99 -DDOUBLE -DDO_MPI -g -O5  -I/home/users/ksiero1/fti/include/ '
  LDFLAGS: '-L/home/users/ksiero1/fti/lib/ -lm -lcrypto'
  using MPI: true
  Threading: none
  Double Precision: true
Run Date/Time: 2017-10-09, 12:30:09
Command Line Parameters:
  doeam: 0
  potDir: pots
  potName: Cu_u6.eam
  potType: funcfl
  nx: 800
  ny: 800
  nz: 800
  xproc: 8
  yproc: 8
  zproc: 8
  Lattice constant: -1 Angstroms
  nSteps: 100
  printRate: 10
  Time step: 1 fs
  Initial Temperature: 600 K
  Initial Delta: 0 Angstroms
[ FTI  Information ] : Variable ID 1 to protect. Current ckpt. size per rank is 1.00MB. 
[ FTI  Information ] : Variable ID 2 to protect. Current ckpt. size per rank is 65.00MB. 
[ FTI  Information ] : Variable ID 3 to protect. Current ckpt. size per rank is 129.00MB. 
[ FTI  Information ] : Variable ID 4 to protect. Current ckpt. size per rank is 513.00MB. 
[ FTI  Information ] : Variable ID 5 to protect. Current ckpt. size per rank is 897.00MB. 
[ FTI  Information ] : Variable ID 6 to protect. Current ckpt. size per rank is 1281.00MB. 
[ FTI  Information ] : Variable ID 7 to protect. Current ckpt. size per rank is 1281.00MB. 
Simulation data: 
  Total atoms        : 2048000000
  Min global bounds  : [   0.0000000000,   0.0000000000,   0.0000000000 ]
  Max global bounds  : [ 2892.0000000000, 2892.0000000000, 2892.0000000000 ]
Decomposition data: 
  Processors         :      8,     8,     8
  Local boxes        :     62,    62,    62 =   238328
  Box size           : [   5.8306451613,   5.8306451613,   5.8306451613 ]
  Box factor         : [   1.0074548875,   1.0074548875,   1.0074548875 ] 
  Max Link Cell Occupancy: 32 of 64
Potential data: 
  Potential type   : Lennard-Jones
  Species name     : Cu
  Atomic number    : 29
  Mass             : 63.55 amu
  Lattice Type     : FCC
  Lattice spacing  : 3.615 Angstroms
  Cutoff           : 5.7875 Angstroms
  Epsilon          : 0.167 eV
  Sigma            : 2.315 Angstroms
Memory data: 
  Intrinsic atom footprint =   88 B/atom 
  Total atom footprint     = -157.000 MB (335.69 MB/node)
  Link cell atom footprint = 1280.082 MB/node
  Link cell atom footprint = 1408.000 MB/node (including halo cell data
Initial energy : -1.166063303598, atom count : 2048000000 
Mon Oct  9 12:30:22 2017: Initialization Finished
Mon Oct  9 12:30:22 2017: Starting simulation
#                                                                                         Performance
#  Loop   Time(fs)       Total Energy   Potential Energy     Kinetic Energy  Temperature   (us/atom)     # Atoms
     70      70.00    -1.166063303598    -1.243619295198     0.077555991600     600.0000     0.0000   2048000000
[ FTI  Information ] : Post-checkpoint took 0.47 sec. (Pt:0.28s, Cl:0.19s) 
[ FTI  Information ] : Ckpt. ID 80 (L1) (1281.00 MB/proc) taken in 42.96 sec. (Wt:0.00s, Wr:42.49s, Ps:0.47s) 
     80      80.00    -1.166048793793    -1.203643980438     0.037595186645     290.8494     2.2586   2048000000
[ FTI  Information ] : Post-checkpoint took 0.78 sec. (Pt:0.22s, Cl:0.56s) 
[ FTI  Information ] : Ckpt. ID 90 (L1) (1281.00 MB/proc) taken in 34.50 sec. (Wt:0.00s, Wr:33.72s, Ps:0.78s) 
     90      90.00    -1.166048002607    -1.203830919192     0.037782916585     292.3017     2.3377   2048000000
[ FTI  Information ] : Post-checkpoint took 0.68 sec. (Pt:0.16s, Cl:0.51s) 
[ FTI  Information ] : Ckpt. ID 100 (L1) (1281.00 MB/proc) taken in 33.82 sec. (Wt:0.00s, Wr:33.15s, Ps:0.68s) 
    100     100.00    -1.166049790544    -1.206871500823     0.040821710279     315.8109     2.3146   2048000000
Mon Oct  9 12:36:51 2017: Ending simulation
Simulation Validation:
  Initial energy  : -1.166063303598
  Final energy    : -1.166049790544
  eFinal/eInitial : 0.999988
  Final atom count : 2048000000, no atoms lost
Timings for Rank 0
        Timer        # Calls    Avg/Call (s)   Total (s)    % Loop
___________________________________________________________________
total                      1     401.7819      401.7819      103.47
loop                       1     388.3197      388.3197      100.00
timestep                   3      92.1447      276.4340       71.19
  position                30       0.1194        3.5818        0.92
  velocity                60       0.1042        6.2535        1.61
  redistribute            31       0.8148       25.2584        6.50
    atomHalo              31       0.4576       14.1847        3.65
  force                   31       8.0059      248.1816       63.91
commHalo                  93       0.1349       12.5416        3.23
commReduce                18       0.1819        3.2744        0.84
Timing Statistics Across 512 Ranks:
        Timer        Rank: Min(s)       Rank: Max(s)      Avg(s)    Stdev(s)
_____________________________________________________________________________
total               37:  401.7036      42:  401.9202    401.7762      0.0357
loop                34:  388.3196     370:  388.4222    388.3436      0.0197
timestep            79:  276.2655     235:  276.5081    276.4445      0.0336
  position         147:    1.3705     221:    6.0085      3.6971      0.9796
  velocity         147:    2.3765     206:    9.8759      6.5194      1.7920
  redistribute     206:   18.4708     417:   37.1847     25.1751      4.2695
    atomHalo       415:    5.8228     417:   29.1367     13.9548      5.2873
  force            481:  241.1729      10:  261.1229    247.7969      2.5561
commHalo           415:    4.1255     417:   27.6639     12.3329      5.3435
commReduce         415:    1.4558     193:    6.4059      3.3989      0.9957
---------------------------------------------------
 Average atom update rate:       2.30 us/atom/task
---------------------------------------------------
---------------------------------------------------
 Average all atom update rate:   0.00 us/atom
---------------------------------------------------
---------------------------------------------------
 Average atom rate:            222.25 atoms/us
---------------------------------------------------
Mon Oct  9 12:36:52 2017: CoMD Ending
-------------------------------------------------------------------------------
End of calculations [pon, 9 paź 2017, 12:36:53 CEST].
-------------------------------------------------------------------------------
```
