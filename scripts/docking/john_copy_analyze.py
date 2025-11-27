## Author: John Bickel
## Last updated 1/25/2018
## This script aggregates all of the vina docking scores
## and aggregates them into a .csv and .txt file for
## easy viewing.

## NOTE: This script MUST be executed from a directory containing the
## PACKAGE directories, not the directory containing your .pdbqt files.
## If you use a different naming scheme, you'll HAVE to change it here.

import sys
import glob


def doit():
    ## This section gathers the names of all the package directories,
    ## and defines aggregate variables.
    dirlist = glob.glob('*')
    everything = []
    failures = []
    
    ## These lines gather user input and open files to write data to.
    ## You can rename it to specific file names so you don't have to
    ## input names each time. Remember to enclose your input with ""
    txtfile=open("johnwashere.txt","w")
    csvfile=open("johnwashere.csv","w")
    print(dirlist)
    ## This for loop iterates through each package directory.
    for directory in dirlist:
    ## This variable gathers the out.pdbqt files vina generates per directory.
        file_names = glob.glob(directory + "/*.pdbqt")
        print(directory)

    ## This for loop iterates through each of the subdirectories in the
    ## package directory and gathers output. 
        for file_name in file_names:
            #print(file_name)
            file = open(file_name)
            lines = file.readlines()
            
            file.close()
            print(file_name)
            try:
            ## This try section splits lines 2 and 3 at specific locations
            ## of the out.pdbqt to gather the docking score and ZINC code,
            ## and splits the file name to give the package value we've set.
            ## If you need more information from the out.pdbqt, you can add
            ## more split values here and append them to the everything variable
            ## and write command below.
                line = lines[1]
                line2 = lines[2]   

                result = float(line.split(':')[1].split()[0])
                #print(result)
              #  zincCode = (line2.split('ZINC')[1].split()[0])
                print("help")
                setname = (file_name.split('out')[0].split()[0])
                print(file_name)

                everything.append([result, setname])
            except:
                failures.append(file_name)
    ## This sorts the data output so that the next for loop can write to the output files. 
    everything.sort(key=lambda x: x[0])
    for p in everything:
        print(p)
        txtfile.write("%0s %0s\n" % (p[1], p[0]))
        csvfile.write("%0s,%0s\n" % (p[1], p[0]))
    print("Done writing your files!")
    ## If any of the data was unprocessable for some reason (no out.pdbqt generated), this
    ## will let you know.
    if len(failures) > 0:
        print('WARNING:', len(failures), 'pdbqt files could not be processed')
    ## Closes the files, saving them to the executed directory.
    txtfile.close()
    csvfile.close()

## Initiates the script.
if __name__ == '__main__':
    doit()
