Hello lovelies

The analysis.sh file will run cpptraj (note you MUST go change Ligand.prtmop to
your actual prmtop in the analysis.sh script, and you MUST change the cpptraj.in
file to have the proper names of your ligands), then it will automatically 
convert all of your files into the correct format, and then it will 
automatically graph them. 

The mmpbsa.sh file will automatically make the files that you need to run 
mmpbsa (note you MUST change all instances of Ligand in the file to your actual
ligand name. You do this with :%s/Ligand/realname/g). Then, it will run mmpbsa,
then it will automatically convert all of your files to the proper format, 
then it will graph them.

**SUPER IMPORTANT: we are doing decomp now!! This will make a graph for you 
		   that shows the contribution of each residue to the free 
		   energy. 

You need EVERYTHING in this folder to properly run the analysis scripts. 

Also Ally is a wondeful human being for figuring out decomp
so I didn't have to. I only had to make a few changes to the script to 
modify it for this project, and it made it go so much faster. 
