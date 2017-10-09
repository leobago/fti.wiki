# List of applications integrated with FTI
[CoMD](Aplications-integrated-with-FTI#CoMD)  
 
## CoMD 
[:arrow_up: Top](Applications-integrated-with-FTI)  
Classical molecular dynamics proxy application.

### File changes
Integrating FTI in CoMD took only addition of ~60 lines of code in 2 files.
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
