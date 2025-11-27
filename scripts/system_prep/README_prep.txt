Hello lovelies 

The convert_vina_output.sh file converts out.pdbqt from docking into the 
pdb of the docked conformation of the ligand. It will also add hydrogens!

SUPER IMPORTANT: This will only work if your ligand is neutrally charged.
		 If it isn't, remove the -h flag and the _withgarbage, 
		 then load the output (Ligand_docked) in Avogadro and 
		 add hydrogens manually. Then remove the removing obabel
		 garbage line (sed...)  from the system_prep.sh and run
		 system_prep.sh.  

The system_prep.sh file will make your mol2 from your docked conformation pdb,
which you get from docking. It has to have hydrogens or else it won't work.
It also makes the frcmod from the mol2, and runs tleap.
You need everything in this file for tleap to work. 

MAKE SURE YOU EDIT THE SYSTEM_PREP.SH AND TLEAP.IN FOR YOUR LIGAND. 
You can do this with:
			:%s/Ligand/realname/g
where realname is the actual name of your ligand. I have all the times it must 
be replaced named "Ligand", so ONLY change realname in this command. Remember 
that you have to be out of insert mode for it to work. 

Also make super sure to visualize your prmtop and inpcrd to make sure 
everything you need is there. The things you need are:
	1. The protein
	2. Your ligand (resid 454)
	3. The heme bound to the cysteine thiolate (resid 453 and resid 393) 
	4. The water
If any of these things aren't there, you messed up and need to fix it.

All error messages are output in nohup.out, so if something goes wrong look 
there. 
