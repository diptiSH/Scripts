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

for yr in range(2001,2015):
    year=str(yr)

    cmd=f'conda run -n ncl_stable ncl BCwriteIntWRF.ncl \'year="{year}"\' \'model="{model}"\' \'scenario="{scenario}"\' '  
    sp.run(cmd, shell=True)

    cmd=f'conda run -n ncl_stable ncl BCwriteIntWRF_6.ncl \'year="{year}"\' \'model="{model}"\' \'scenario="{scenario}"\' '
    sp.run(cmd, shell=True)

    cmd=f'conda run -n ncl_stable ncl BCwriteIntWRF_12.ncl \'year="{year}"\' \'model="{model}"\' \'scenario="{scenario}"\' '
    sp.run(cmd, shell=True)

    cmd=f'conda run -n ncl_stable ncl BCwriteIntWRF_18.ncl \'year="{year}"\' \'model="{model}"\' \'scenario="{scenario}"\' '
    sp.run(cmd, shell=True)
  
print('all done')

