begin

 fvar = addfile("/blue/dhingmire/CMIP6_WRFIn/CESM2/historical/InputWRF/CESM2_historical_sst_2000.nc","r")
 printVarSummary(fvar->sst_regrid(:,{10:80},{180:260}))
 sst_orig=fvar->sst_regrid(:,{10:80},{180:260})
 lat=sst_orig&lat
 print(lat)
 exit


 fdelta = addfile("/blue/dhingmire/CMIP6_WRFIn/CESM2/historical/histClimatology/delta/CESM2_hist_1980_2014_sst_clim_0Z.nc","r")
 printVarSummary(fdelta->sst_regrid)
 sst_delta=fdelta->sst_regrid 
 
 ;BC_SST2000=fvar->sst_regrid(:,{10:80},{180:260})+fdelta->sst_regrid
 BC_SST2000=sst_orig+sst_delta
 printVarSummary(BC_SST2000) 
 
 ;copy_VarCoords(fvar->sst_regrid,BC_SST2000)
 copy_VarMeta(sst_orig,BC_SST2000)
 printVarSummary(BC_SST2000)

 ncdf = addfile("testSSTBC.nc" ,"c")
 ncdf->sst_regrid  = BC_SST2000    

end
