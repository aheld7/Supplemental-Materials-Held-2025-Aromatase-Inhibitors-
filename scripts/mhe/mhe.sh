#! /bin/bash -f

export CUDA_VISIBLE_DEVICES=0

#run the program

#Minimization

$AMBERHOME/bin/pmemd.cuda -O -i min1.mdin -p example.prmtop -c example.inpcrd -ref example.inpcrd -o example_min1.mdout -r example_min1.rst7 -x example_min1.nc

$AMBERHOME/bin/pmemd.cuda -O -i min2.mdin -p example.prmtop -c example_min1.rst7 -ref example_min1.rst7 -o example_min2.mdout -r example_min2.rst7 -x example_min2.nc

$AMBERHOME/bin/pmemd.cuda -O -i min3.mdin -p example.prmtop -c example_min2.rst7 -ref example_min2.rst7 -o example_min3.mdout -r example_min3.rst7 -x example_min3.nc

$AMBERHOME/bin/pmemd.cuda -O -i min4.mdin -p example.prmtop -c example_min3.rst7 -ref example_min3.rst7 -o example_min4.mdout -r example_min4.rst7 -x example_min4.nc

$AMBERHOME/bin/pmemd.cuda -O -i min5.mdin -p example.prmtop -c example_min4.rst7 -ref example_min4.rst7 -o example_min5.mdout -r example_min5.rst7 -x example_min5.nc

$AMBERHOME/bin/pmemd.cuda -O -i min6.mdin -p example.prmtop -c example_min5.rst7 -ref example_min5.rst7 -o example_min6.mdout -r example_min6.rst7 -x example_min6.nc

$AMBERHOME/bin/pmemd.cuda -O -i min7.mdin -p example.prmtop -c example_min6.rst7 -ref example_min6.rst7 -o example_min7.mdout -r example_min7.rst7 -x example_min7.nc

#Heating

$AMBERHOME/bin/pmemd.cuda -O -i heat.mdin -p example.prmtop -c example_min7.rst7 -ref example_min7.rst7 -o example_heat.mdout -r example_heat.rst7 -x example_heat.nc

#Equilibration

$AMBERHOME/bin/pmemd.cuda -O -i eq1.mdin -p example.prmtop -c example_heat.rst7 -ref example_heat.rst7 -o example_eq1.mdout -r example_eq1.rst7 -x example_eq1.nc

$AMBERHOME/bin/pmemd.cuda -O -i eq2.mdin -p example.prmtop -c example_eq1.rst7 -ref example_eq1.rst7 -o example_eq2.mdout -r example_eq2.rst7 -x example_eq2.nc

$AMBERHOME/bin/pmemd.cuda -O -i eq3.mdin -p example.prmtop -c example_eq2.rst7 -ref example_eq2.rst7 -o example_eq3.mdout -r example_eq3.rst7 -x example_eq3.nc

$AMBERHOME/bin/pmemd.cuda -O -i eq4.mdin -p example.prmtop -c example_eq3.rst7 -ref example_eq3.rst7 -o example_eq4.mdout -r example_eq4.rst7 -x example_eq4.nc

$AMBERHOME/bin/pmemd.cuda -O -i eq5.mdin -p example.prmtop -c example_eq4.rst7 -ref example_eq4.rst7 -o example_eq5.mdout -r example_eq5.rst7 -x example_eq5.nc

$AMBERHOME/bin/pmemd.cuda -O -i eq6.mdin -p example.prmtop -c example_eq5.rst7 -ref example_eq5.rst7 -o example_eq6.mdout -r example_eq6.rst7 -x example_eq6.nc

$AMBERHOME/bin/pmemd.cuda -O -i eq7.mdin -p example.prmtop -c example_eq6.rst7 -ref example_eq6.rst7 -o example_eq7.mdout -r example_eq7.rst7 -x example_eq7.nc

