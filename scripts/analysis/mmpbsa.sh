#! /bin/bash -f 

module load amber/16
module load openmpi-x86_64

echo let us make some mmpbsa prmtops boys and girls
ante-MMPBSA.py -p Ligand.prmtop -c Ligand_dry.prmtop -r aromatase.prmtop -l Ligand_ligand.prmtop -s :WAT:Cl- -n :454

echo running mmpbsa 
mpirun -np 12 $AMBERHOME/bin/MMPBSA.py.MPI -O -i mmpbsa.in -o FINAL_RESULTS_MMPBSA.dat -do FINAL_DECOMP_MMPBSA.dat -sp Ligand.prmtop -cp Ligand_dry.prmtop -rp aromatase.prmtop -lp Ligand_ligand.prmtop -y *imaged_solv*nc -eo mmgbsa__seed1.csv

echo making mmgbsa output files for energy vs time 
cat mmgbsa__seed1.csv | sed -n -e '/DELTA Energy Terms/,$p' | sed '1,2d' | sed 's/,/ /g' | awk '{print 0.1*$1, $8}' |head -n -2 > new_mmgbsa__seed1.dat

echo making decomp file for gnuplot
cat FINAL_DECOMP_MMPBSA.dat | sed -n -e '/TOTAL/,$p' | sed '1,2d' | sed 's/,/ /g' | awk '{print $1, $21}' |head -n -2 > new_FINAL_DECOMP_MMPBSA.dat
paste new_FINAL_DECOMP_MMPBSA.dat | column -s $'\t' -t > new2_FINAL_DECOMP_MMPBSA.dat
cat new2_FINAL_DECOMP_MMPBSA.dat | awk '{print $1, $2, $4}' > new3_FINAL_DECOMP_MMPBSA.dat

echo time to make some graphs
gnuplot gnuplot_mmpbsa.in
gnuplot gnuplot_decomp.in

echo All done ^-^ 
