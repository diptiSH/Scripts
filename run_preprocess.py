#### Script to run ncl scripts to vertically interpolate ta, va, ua and hus
### Calculate pmsl, soil moisture and regrid sst
### create WRF intermediate binary file
### inputs are model, scenario and year
### based on inputs it reads in nc files and do calculations
  
import subprocess as sp
import json
import os
import sys


#for yr in range(1979,2010):
model='CESM2'
scenario='historical'
varList=['ta','ua','va','hus']

for yr in range(2000,2001):
    year=str(yr)
### vertical interpolation
    #for var in varList:
     #   cmd=f'conda run -n ncl_stable ncl vintht2p_ecmwf_{var}.ncl \'year="{year}"\' \'model="{model}"\' \'scenario="{scenario}"\' '  
      #  print(cmd)
       # sp.run(cmd, shell=True)

### Calculation of 2D/Surface variables
#getSurfVars.ncl

    cmd=f'conda run -n ncl_stable ncl getSurfVars.ncl \'year="{year}"\' \'model="{model}"\' \'scenario="{scenario}"\' '  
    print(cmd)
    sp.run(cmd, shell=True)

## write intermediate files
#writeIntWRF.ncl

    cmd=f'conda run -n ncl_stable ncl writeIntWRF.ncl \'year="{year}"\' \'model="{model}"\' \'scenario="{scenario}"\' '  
    print(cmd)
    sp.run(cmd, shell=True)
    print('done ',year)
print('all done')

