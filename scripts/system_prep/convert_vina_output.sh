#! /bin/bash


for dir in R*/; do
	cd $dir
	pdbname=$( cut -d '/' -f 1 <<< "$dir")
	obabel -ipdbqt out.pdbqt -O Ligand_docked_withgarbage.pdb -h
	cd ..
done

echo "Finished!"
