PREFIX="$1"
##cd ~/fastsimcoal/$PREFIX/bestrun
cd bestrun
# create temporary obs file with name _maxL_MSFS.obs
cp ${PREFIX}_jointMAFpop1_0.obs ${PREFIX}_maxL_jointMAFpop1_0.obs

# Run fastsimcoal 20 times (in reality better 100 times) to get the likelihood of the observed SFS under the best parameter values with 1 mio simulated SFS.
for i in {1..100}
do
 fsc28 -i ${PREFIX}_maxL.par -n1000000 -m -q -0
 # Fastsimcoal will generate a new folder called ${model}_maxL and write files in there

 # collect the lhood values (Note that >> appends to the file, whereas > would overwrite it)
 sed -n '2,3p' ${PREFIX}_maxL/${PREFIX}_maxL.lhoods  >> ${PREFIX}.lhoods

 # delete the folder with results
# rm -r ${PREFIX}_maxL/
done
caoxy@sxding-PowerEdge-R940xa:/mnt/share/cxy/project/00.cyanopodus/01.reseq/06.fastsimcoal2/04.3pop/01.model1$ cat new.sh
PREFIX="3pop"

for i in {1..10};do
	mkdir "run$i"
	cd "run$i"
	ln -s ../${PREFIX}* ./
	nohup fsc28 -t ${PREFIX}.tpl -e ${PREFIX}.est -m -0 -C 10 -n 200000 -L 40 -s 0 -M -c 0 -q &
	cd ..
	if ((i % 10 == 0)); then
		wait
	fi

done
wait

