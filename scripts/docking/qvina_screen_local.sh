#! /bin/bash

## This is the script provided by vina for docking purposes. Execute within the directory
## containing your .pdbqt files. NOTE: If you use a different naming scheme than "set#",
## you MUST change it in the for loop below or your docking WILL NOT WORK.

for f in *.pdbqt; do
    b=`basename $f .pdbqt`
    echo Processing ligand $b
    mkdir -p $b
    qvina02 --config conf.txt --ligand $f --out ${b}/out.pdbqt --log ${b}/log.txt
done
