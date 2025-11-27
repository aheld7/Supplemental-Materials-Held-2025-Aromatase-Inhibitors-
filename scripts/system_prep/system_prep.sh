#! /bin/bash -f 

module load amber/16

echo we need to remove the lower ranked models from the obabel output  
sed '/^ENDMDL/,$d' Ligand_docked_all_models.pdb > Ligand_docked.pdb

echo time to make mol2 of Ligand pdb that has hydrogens
antechamber -i Ligand_docked.pdb -fi pdb -o Ligand.mol2 -fo mol2 -c bcc -s 2 -nc 0 -m 1

echo now for the frcmod
parmchk -i Ligand.mol2 -f mol2 -o Ligand.frcmod

echo running tleap
tleap -f tleap.in 

echo removing the excess antechamber files
rm ANTECHAMBER_AC.AC
rm ANTECHAMBER_AC.AC0
rm ANTECHAMBER_AM1BCC.AC
rm ANTECHAMBER_AM1BCC_PRE.AC
rm ANTECHAMBER_BOND_TYPE.AC
rm ANTECHAMBER_BOND_TYPE.AC0
rm ATOMTYPE.INF
