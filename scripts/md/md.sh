#! /bin/bash -f

export CUDA_VISIBLE_DEVICES=1

#run the program

Unrestrained

$AMBERHOME/bin/pmemd.cuda -O -i md.mdin -p example.prmtop -c example_eq7.rst7 -ref example_eq7.rst7 -o example_md001.mdout -r example_md001.rst7 -x example_md001.nc

$AMBERHOME/bin/pmemd.cuda -O -i md.mdin -p example.prmtop -c example_md001.rst7 -ref example_md001.rst7 -o example_md002.mdout -r example_md002.rst7 -x example_md002.nc

$AMBERHOME/bin/pmemd.cuda -O -i md.mdin -p example.prmtop -c example_md002.rst7 -ref example_md002.rst7 -o example_md003.mdout -r example_md003.rst7 -x example_md003.nc

$AMBERHOME/bin/pmemd.cuda -O -i md.mdin -p example.prmtop -c example_md003.rst7 -ref example_md003.rst7 -o example_md004.mdout -r example_md004.rst7 -x example_md004.nc
