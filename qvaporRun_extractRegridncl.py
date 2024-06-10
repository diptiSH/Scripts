#### Script to run ncl file that extract and regrid to ERA5 grid  WRFoutputs

import subprocess as sp
import json
import os
import sys


foldList=['ERA5_SST_aer_opt2_mp8_qnudge','wps usetheta1']

for expFold in foldList:

    #expFold='KF_WPS_usetheta'# 'ERA5_SST_aer_opt2_mp8_qnudge'
    inputfold='/blue/dhingmire/WRFOutputs/'+expFold
    outputfold='/blue/dhingmire/NCL_WRFExtracts/'+expFold

    if not  os.path.exists(outputfold):
        print('create folder')
        os.makedirs(outputfold)

    for file in os.listdir(inputfold):
    
        cmd=f'conda run -n ncl_stable ncl  qvapor_extract_regridVars.ncl \'inputfold="{inputfold}/"\' \'outputfold="{outputfold}/"\' \'inputF="{file}"\' '

        print(cmd)

        sp.run(cmd, shell=True)

    print('finish ncl')

  #      print(cmd)

