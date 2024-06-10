import subprocess as sp
import json
import os
import sys

#arg_input_dirpath='/blue/dhingmire/ParkerWRFInputRoms/2017/BestForecast2017Aug'
arg_input_dirpath='/blue/dhingmire/ParkerWRFInputRoms/2017/2017'

os.chdir(arg_input_dirpath)
for t in range(24):
    fstr=f'f{t:02d}'
    print(fstr)
    cmd=f'find  -maxdepth 2 -type f -name "*{fstr}*" -delete'
    print(cmd)
    sp.run(cmd,shell=True)
for t in range(48,85):
    fstr=f'f{t:02d}'
    print(fstr)
    cmd=f'find  -maxdepth 2 -type f -name "*{fstr}*" -delete'
    print(cmd)
    sp.run(cmd,shell=True)
   
for file in os.listdir(arg_input_dirpath):
    fin=arg_input_dirpath+'/'+file  
    os.chdir(fin)
    #fin=arg_input_dirpath
    #os.chdir(fin)
    cmd=f'mv wrfout* ../../best_forecast_2017/'
    #cmd=f'mv wrfout* ../best_forecast_2017/'
    sp.run(cmd,shell=True)
    

