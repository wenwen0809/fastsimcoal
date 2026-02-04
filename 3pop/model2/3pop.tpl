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
0 0 0
0 0 MIGRADO
0 MIGDORA 0
//Migration matrix 1
0 0 0
0 0 0
0 0 0
//historical event: time, source, sink, migrants, new deme size, new growth rate, migration matrix index
6 historical event
12000 2 2 0 1 0 0
5000000 2 2 0 intensity_ra 0 1 instbot
5000000 1 1 0 intensity_do 0 1 instbot
5000000 2 1 MIGRADO 1 0 1
5000000 1 2 MIGRARA 1 0 1
10000000 1 0 1 1 0 2
//Number of independent loci [chromosome] 
1 0
//Per chromosome: Number of contiguous linkage Block: a block is a set of contiguous loci
1
//per Block:data type, number of loci, per generation recombination and mutation rates and optional parameters
FREQ 1 0 5.97e-9 OUTEXP

