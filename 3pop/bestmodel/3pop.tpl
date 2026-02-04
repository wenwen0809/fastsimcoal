//Parameters for the coalescence simulation program : fastsimcoal.exe
3 samples to simulate :
//Population effective sizes (number of genes)
Nom$
Ndo$
Nra$
//Haploid samples sizes 
6 
16 
16
//Growth rates: negative growth implies population expansion
0
0
0
//Number of migration matrices : 0 implies no migration between demes
2
//Migration matrix 0
0 mig_om2do$ mig_om2ra$
0 0 mig_do2ra$
mig_ra2om$ mig_ra2do$ 0 
//Migration matrix 1
0 0 0
0 0 0
0 0 0
//historical event: time, source, sink, migrants, new deme size, new growth rate, migration matrix index
9 historical event
t_stop_mig$ 0 0 0 1 0 1
t_stop_mig$ 1 1 0 1 0 1
t_stop_mig$ 2 2 0 1 0 1
t_div_ra$ 2 2 0 intensity_bot_ra$ 0 0 instbot
t_div_ra$ 2 1 1 1 0 0
t_div_do$ 1 1 0 intensity_bot_do$ 0 1 instbot
t_div_do$ 1 0 1 1 0 1
t_div_do$ 0 0 0 1 0 1
t_anc$ 0 0 0 1 0 1
//Number of independent loci [chromosome] 
1 0
//Per chromosome: Number of contiguous linkage Block: a block is a set of contiguous loci
1
//per Block:data type, number of loci, per generation recombination and mutation rates and optional parameters
FREQ 1 0 5.97e-9 OUTEXP
