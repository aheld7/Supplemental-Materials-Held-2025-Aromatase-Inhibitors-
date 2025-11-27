Hello lovelies

This is where you get the things to dock your ligands to the enzyme! All you
need is the qvina_screen_local.sh file, the conf.txt file, the 3s79_new.pdb and
3s79_new.pdbqt, and the prepare_ligand4.py. If you feel like putting all your
docking scores in a big text file, use the john_copy_analyze.py. 

The new convert_vina_output script will convert your docked conformation pdbqt
(out.pdbqt) to the pdb (Ligand.pdbqt), and it will automatically add hydrogens.
Make sure you change the file to output the pdb with the proper name of your 
pdb file.


**SUPER IMPORTANT: visualize your ligand pdb to make sure the hydrogens were 
                   properly added. 

**ALSO SUPER IMPORTANT: this will only work if your ligand is neutrally charged.
                        If it isn't, you'll have to add hydrogens manually in 
                        avogadro. 
