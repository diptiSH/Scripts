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
       
for year in range(2019,2023):
    yr=str(year)
    now = datetime.now() 
    print(yr, now) 
    inputDir="/blue/dhingmire/Prod_Outputs/ERA5/"+yr+"/d2"
    outDir="/blue/dhingmire/Processed_data/ERA5/surfFiles/"
    for file in os.listdir(inputDir):
        if str(year+1)+'-09' in file:
            print(year+1)
        else:
            inputnc=Dataset(inputDir+"/"+file)
            WriteSurfVariables(inputnc,outDir,file)
            Write3DVariables(inputnc,outDir,file)
        
       
      
 
    now = datetime.now()
    print("now =", now)
