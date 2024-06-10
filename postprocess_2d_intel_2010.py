from netCDF4 import Dataset
import netCDF4 as nc
import numpy as np
import xarray as xr
from wrf import getvar, vinterp, ALL_TIMES
import os
from datetime import datetime

def WriteSurfVariables(inputnc,outDir,file):
    varlist=['slp','T2','td2','uvmet10','Q2','PSFC','RAINC','RAINNC','SWDOWN','GLW','HFX',
        'LH','OLR','SNOW','SST','QFX']
    for var in varlist:
        outvar=getvar(inputnc,var,timeidx=ALL_TIMES)
        del outvar.attrs['projection']
        outvar.to_netcdf(outDir+var+"_"+file)

def Write3DVariables(inputnc,outDir,file):
   
    varlist=['tk','rh','geopt','wa','omega','QVAPOR']
    vert_coords="pressure"
    interp_levels=[1000, 925, 850, 800, 700, 600, 500, 400, 300, 250]
    for var in varlist:
        outvar=getvar(inputnc,var,timeidx=ALL_TIMES)
        outvar_vint=vinterp(inputnc,outvar,vert_coords,interp_levels,extrapolate=True,timeidx=ALL_TIMES)
        del outvar_vint.attrs['projection']
        outvar_vint.to_netcdf(outDir+var+"_"+file) 
       



now = datetime.now()
print("now =", now)

outDir="/blue/dhingmire/Processed_data/ERA5/intel_Compiler/"
inputDir="/blue/dhingmire/Prod_Outputs/ERA5/intel_2010"
for file in os.listdir(inputDir):
    if str(2011)+'-09' in file:
        print(2011)
    else:
        inputnc=Dataset(inputDir+"/"+file)
        WriteSurfVariables(inputnc,outDir,file)
        Write3DVariables(inputnc,outDir,file)
        
       
      
 
now = datetime.now()
print("now =", now)
