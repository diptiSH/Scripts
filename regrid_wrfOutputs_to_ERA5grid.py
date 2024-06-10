## script for regriding wrOutput to ERA5 fo varifiation
import subprocess as sp
import json
import os
import sys
import getopt


def myfunc(argv):
    arg_input_dirpath = ""
    arg_output_dirpath = ""
    arg_help = "{0} -i <input_directory>  -o <output_directory>".format(argv[0])

    try:
        opts, args = getopt.getopt(argv[1:], "hi:o:", ["help", "input_directory=",
         "output_directory="])
    except:
         print(arg_help)
         sys.exit(2)

    for opt, arg in opts:
        if opt in ("-h", "--help"):
            print(arg_help)  # print the help message
            sys.exit(2)
        elif opt in ("-i", "--input_directory"):
            arg_input_dirpath = arg
        elif opt in ("-o", "--output_directory"):
            arg_output_dirpath = arg

    print('input_directory:', arg_input_dirpath)
    print('output_directory:', arg_output_dirpath)

    # create output directory if not present
    if not os.path.isdir(arg_output_dirpath):
            os.makedirs(arg_output_dirpath)

    # list files of input directory ending with .nc
    for file in os.listdir(arg_input_dirpath):
        fin=arg_input_dirpath+'/'+file
        if not os.path.isdir(fin):         
            fout=arg_output_dirpath+'/regrid_'+file
            cmd=f'cdo -remapbil,/blue/dhingmire/ERA5_hourly_Surf/ERA5_.25grid.txt -select,name=Q2,T2,PSFC,U10,V10,ITIMESTEP,RAINC,RAINNC,SWDOWN,GLW,HFX,LH {fin} {fout}' 
            print(cmd)
            sp.run(cmd, shell=True)



if __name__ == "__main__":
    myfunc(sys.argv)

