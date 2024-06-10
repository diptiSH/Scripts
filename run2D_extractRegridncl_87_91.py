#### Script to run ncl file that extract and regrid to ERA5 grid  WRFoutputs

import subprocess as sp
import json
import os
import sys


for year in range(1987,1992):#,2023): 
    expFold=str(year)# 'ERA5_SST_aer_opt2_mp8_qnudge'
    inputfold='/blue/dhingmire/Prod_Outputs/ERA5/'+expFold+'/d2'
    print(year)
    for file in os.listdir(inputfold):

        if str(year+1)+'-09' in file: 
    
            cmd=f'conda run -n ncl_stable ncl  extract_surfWRFOut.ncl  \'inputfold="{inputfold}/"\'  \'inputF="{file}"\' '

            print(cmd)

        else:

            cmd=f'conda run -n ncl_stable ncl  extract_surfWRFOut.ncl  \'inputfold="{inputfold}/"\'  \'inputF="{file}"\' '

            sp.run(cmd, shell=True)

print('finish ncl')

  #      print(cmd)

