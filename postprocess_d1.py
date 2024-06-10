from netCDF4 import Dataset
import netCDF4 as nc
import numpy as np
import xarray as xr
import os
from datetime import datetime
import xwrf 
import subprocess as sp

index_array = xr.DataArray([0,6,12,18], dims="Time")

for year in range(2022,2023):
    yr=str(year)
    now = datetime.now()
    print(yr, now)
    inputDir="/blue/dhingmire/Prod_Outputs/ERA5/"+yr+"/d1"
    outDir="/blue/dhingmire/Processed_data/ERA5/6hourly_unstaggered_xwrfpostprocessed/d1/"+yr+"/"
    if not  os.path.exists(outDir):
        print('create folder ', yr)
        os.makedirs(outDir) 

    for file in os.listdir(inputDir):
        print(file)
        if not  os.path.exists(outDir+file):
            #if str(year+1)+'-09' in file:
            if str(year)+'-12-31' in file:  # last day file
           # print(year+1)
                cmd=f'cp {inputDir}/{file} {outDir}'
                sp.run(cmd, shell=True)
            else:
                ds = xr.open_dataset(inputDir+"/"+file, chunks='auto').xwrf.postprocess()
                ds2=ds.isel(Time=index_array)
                ds2['XTIME']=ds2.Time
                (ds2.drop('wrf_projection')).to_netcdf(outDir+file)
   
