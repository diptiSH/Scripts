begin

 fvar = addfile("/blue/dhingmire/CMIP6_WRFIn/CESM2/historical/InputWRF/CESM2_historical_ta_2000.nc","r")
 printVarSummary(fvar->ta(:,:,{10:80},{180:260}))
 sst_orig=fvar->ta(::4,:,{10:80},{180:260})
 print(cd_calendar(sst_orig&time,0))


 sst_orig2=fvar->ta(1::4,:,{10:80},{180:260})
 print(cd_calendar(sst_orig2&time,0))

 sst_orig3=fvar->ta(2::4,:,{10:80},{180:260})
 print(cd_calendar(sst_orig3&time,0))

 sst_orig4=fvar->ta(3::4,:,{10:80},{180:260})
 print(cd_calendar(sst_orig4&time,0))
 
 fdelta1 = addfile("/blue/dhingmire/CMIP6_WRFIn/CESM2/historical/histClimatology/delta/CESM2_hist_1980_2014_ta_clim_0Z.nc","r")
; printVarSummary(fdelta1->ta)
 sst_delta=fdelta1->ta 
 printVarSummary(sst_delta)


 
 ;BC_SST2000=fvar->sst_regrid(:,{10:80},{180:260})+fdelta->sst_regrid
; BC_SST2000=sst_orig+sst_delta
 ;printVarSummary(BC_SST2000) 
 
 ;copy_VarCoords(fvar->sst_regrid,BC_SST2000)
 ;copy_VarMeta(sst_orig,BC_SST2000)
 ;printVarSummary(BC_SST2000)

 ;ncdf = addfile("testSSTBC.nc" ,"c")
 ;ncdf->sst_regrid  = BC_SST2000    

end
