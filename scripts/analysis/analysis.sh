#! /bin/csh -f 

echo it is cpptraj time 
cpptraj -p Ligand.prmtop -i cpptraj.in

echo time to convert our cpptraj outputs from frames to ns fam
cat rmsd_all.dat | awk '{print 0.1*$1, $2}' > new_rmsd_all.dat
cat rmsd_protein.dat | awk '{print 0.1*$1, $2}' > new_rmsd_protein.dat
cat Dist_Gln174_Asp265.dat | awk '{print 0.1*$1, $2}' > new_Dist_Gln174_Asp265.dat
cat Dist_Gln174_Glu439.dat | awk '{print 0.1*$1, $2}' > new_Dist_Gln174_Glu439.dat
cat Dist_Gln181_Leu433.dat | awk '{print 0.1*$1, $2}' > new_Dist_Gln181_Leu433.dat
cat Dist_Met330_Ala262.dat | awk '{print 0.1*$1, $2}' > new_Dist_Met330_Ala262.dat
cat Dist_Trp180_Leu433.dat | awk '{print 0.1*$1, $2}' > new_Dist_Trp180_Leu433.dat
cat Dist_Ala263_Met330.dat | awk '{print 0.1*$1, $2}' > new_Dist_Ala263_Met330.dat

echo now we gonna gnuplot it up 
gnuplot gnuplot_rmsd.in
gnuplot gnuplot_rmsf.in
gnuplot gnuplot_distance1.in
gnuplot gnuplot_distance2.in
gnuplot gnuplot_distance3.in
gnuplot gnuplot_distance4.in

echo now we shall take out just the hydrogen bonding that we care about
cat avghb.dat | grep UNL > UNL_hbond.dat 
