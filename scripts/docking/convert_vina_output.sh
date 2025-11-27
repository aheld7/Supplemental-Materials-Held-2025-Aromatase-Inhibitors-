#! /bin/bash


for dir in R*/; do
	cd $dir
	pdbname=$( cut -d '/' -f 1 <<< "$dir")
	obabel -h -ipdbqt out.pdbqt -O example.pdb
	cd ..
done

echo "Finished!"
