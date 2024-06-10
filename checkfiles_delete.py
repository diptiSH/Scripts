#### Script to check if postprocessing is done and then delete original wrf output
  
import subprocess as sp
import json
import os
import sys


for year in range(1980,1987):
    expFold=str(year)# 'ERA5_SST_aer_opt2_mp8_qnudge'
    inputfold='/blue/dhingmire/Prod_Outputs/ERA5/'+expFold+'/d2'
    print(year)
    for file in os.listdir(inputfold):
        if str(year+1)+'-09' in file:
            chkFile='/blue/dhingmire/Processed_data/ERA5/6hourly_unstaggered_xwrfpostprocessed/'+str(year)+'/'+file
            status=os.path.isfile(chkFile)
            
        else:
            cmd=f'conda run -n ncl_stable ncl  extract_3DVars_pLev.ncl \'inputfold="{inputfold}/"\'  \'inputF="{file}"\' '

       # print(cmd)

            sp.run(cmd, shell=True)



