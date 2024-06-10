; original file https://github.com/vyesubabu/work/blob/master/dynamical_downscaling/gfdl_to_im/gfdl2wpsim.ncl
load "$NCARG_ROOT/lib/ncarg/nclscripts/contrib/cd_string.ncl"

begin
  inFold="/blue/dhingmire/CMIP6_WRFIn/"+model+"/"+scenario+"/InputWRF/"
  deltaFold="/blue/dhingmire/CMIP6_WRFIn/"+model+"/"+scenario+"/histClimatology/delta/"
  print("Input Files")  
  oroLSF=inFold+model+"_"+scenario+"_zsfc_"+year+".nc"
  print("open invriant orography and LandSeaMask file")
  inOroLS=addfile(oroLSF,"r") ; 'invariant data'
  
  f_landmask=inFold+model+"_"+scenario+"_lsm_"+year+".nc"
  inLSM=addfile(f_landmask,"r") ;

   
  f_ta=addfile(inFold+model+"_"+scenario+"_ta_"+year+".nc","r")
  print("read variables at plevels")
  T_old=f_ta->ta(::4,:,{10:80},{180:260})
  ;;;;;;;;; Bias correct sst
  fdelta = addfile(deltaFold+model+"_hist_1980_2014_ta_clim_0Z.nc","r")
  ta_delta=fdelta->ta
  T=T_old+ta_delta

  time=T_old&time
  ;print(time)
  lon=T_old&lon
  ;print(lon)
  lat=T_old&lat
  print(lat)
  lev=f_ta->lev_p
  print(lev)
 

  f_ua=addfile(inFold+model+"_"+scenario+"_ua_"+year+".nc","r")
  U_old=f_ua->ua(::4,:,{10:80},{180:260})
  ;;;;;;;;; Bias correct sst
  fdelta = addfile(deltaFold+model+"_hist_1980_2014_ua_clim_0Z.nc","r")
  ua_delta=fdelta->ua
  U=U_old+ua_delta

  f_va=addfile(inFold+model+"_"+scenario+"_va_"+year+".nc","r")
  V_old=f_va->va(::4,:,{10:80},{180:260})
  ;;;;;;;;; Bias correct sst
  fdelta = addfile(deltaFold+model+"_hist_1980_2014_va_clim_0Z.nc","r")
  va_delta=fdelta->va
  V=V_old+va_delta

  f_hus=addfile(inFold+model+"_"+scenario+"_hus_"+year+".nc","r")
  Q_old=f_hus->hus(::4,:,{10:80},{180:260})
  ;;;;;;;;; Bias correct sst
  fdelta = addfile(deltaFold+model+"_hist_1980_2014_hus_clim_0Z.nc","r")
  hus_delta=fdelta->hus
  Q=Q_old+hus_delta
  
  print("calculate dimensions")
  dsizes_x = dimsizes(T)
  ntime    = dsizes_x(0)
  nlev     = dsizes_x(1)
  nlat     = dsizes_x(2)
  nlon     = dsizes_x(3)
  
  print("read variables at surface")

  f_pmsl=addfile(inFold+model+"_"+scenario+"_pmsl_"+year+".nc","r")
  SLP=f_pmsl->pmsl(::4,{10:80},{180:260})
  printVarSummary(SLP)
  
  f_ps=addfile(inFold+model+"_"+scenario+"_ps_"+year+".nc","r")
  PS=f_ps->ps(::4,{10:80},{180:260})


;;;;;; all following vars are daily make them 6hourly

  f_tskin=addfile(inFold+model+"_"+scenario+"_tskin_"+year+".nc","r")
  TSKIN=f_tskin->tskin(:,{10:80},{180:260})
  ;TSKIN = new((/ntime,nlat,nlon/),float) ; create a 6 hourly variable and repeat 4x daily
  ;TSKIN(::4,:,:)=TSKIN_DAY
  ;TSKIN(1::4,:,:)=TSKIN_DAY
  ;TSKIN(2::4,:,:)=TSKIN_DAY
  ;TSKIN(3::4,:,:)=TSKIN_DAY
 
  f_tsoil1=addfile(inFold+model+"_"+scenario+"_tsoil1_"+year+".nc","r")
  TSOIL1_6=f_tsoil1->tsoil1(:,{10:80},{180:260})
  ;TSOIL1_6 = new((/ntime,nlat,nlon/),float) ; create a 6 hourly variable and repeat 4x daily
  ;TSOIL1_6(::4,:,:)=TSOIL1_6_DAY
  ;TSOIL1_6(1::4,:,:)=TSOIL1_6_DAY
  ;TSOIL1_6(2::4,:,:)=TSOIL1_6_DAY
  ;TSOIL1_6(3::4,:,:)=TSOIL1_6_DAY

  f_tsoil2=addfile(inFold+model+"_"+scenario+"_tsoil2_"+year+".nc","r")
  TSOIL2_6=f_tsoil2->tsoil2(:,{10:80},{180:260})
  ;TSOIL2_6 = new((/ntime,nlat,nlon/),float) ; create a 6 hourly variable and repeat 4x daily
  ;TSOIL2_6(::4,:,:)=TSOIL2_6_DAY
  ;TSOIL2_6(1::4,:,:)=TSOIL2_6_DAY
  ;TSOIL2_6(2::4,:,:)=TSOIL2_6_DAY
  ;TSOIL2_6(3::4,:,:)=TSOIL2_6_DAY 

  f_tsoil3=addfile(inFold+model+"_"+scenario+"_tsoil3_"+year+".nc","r")
  TSOIL3_6=f_tsoil3->tsoil3(:,{10:80},{180:260})
  ;TSOIL3_6 = new((/ntime,nlat,nlon/),float) ; create a 6 hourly variable and repeat 4x daily
  ;TSOIL3_6(::4,:,:)=TSOIL3_6_DAY
  ;TSOIL3_6(1::4,:,:)=TSOIL3_6_DAY
  ;TSOIL3_6(2::4,:,:)=TSOIL3_6_DAY
  ;TSOIL3_6(3::4,:,:)=TSOIL3_6_DAY 
 
  f_tsoil4=addfile(inFold+model+"_"+scenario+"_tsoil4_"+year+".nc","r")
  TSOIL4_6=f_tsoil4->tsoil4(:,{10:80},{180:260})
  ;TSOIL4_6 = new((/ntime,nlat,nlon/),float) ; create a 6 hourly variable and repeat 4x daily
  ;TSOIL4_6(::4,:,:)=TSOIL4_6_DAY
  ;TSOIL4_6(1::4,:,:)=TSOIL4_6_DAY
  ;TSOIL4_6(2::4,:,:)=TSOIL4_6_DAY
  ;TSOIL4_6(3::4,:,:)=TSOIL4_6_DAY

  f_msoil1=addfile(inFold+model+"_"+scenario+"_qsoil1_"+year+".nc","r")
  MSOIL1_6=f_msoil1->qsoil1(:,{10:80},{180:260})
  ;MSOIL1_6 = new((/ntime,nlat,nlon/),float) ; create a 6 hourly variable and repeat 4x daily
  ;MSOIL1_6(::4,:,:)=MSOIL1_6_DAY
  ;MSOIL1_6(1::4,:,:)=MSOIL1_6_DAY
  ;MSOIL1_6(2::4,:,:)=MSOIL1_6_DAY
  ;MSOIL1_6(3::4,:,:)=MSOIL1_6_DAY

  f_msoil2=addfile(inFold+model+"_"+scenario+"_qsoil2_"+year+".nc","r")
  MSOIL2_6=f_msoil2->qsoil2(:,{10:80},{180:260})
  ;MSOIL2_6 = new((/ntime,nlat,nlon/),float) ; create a 6 hourly variable and repeat 4x daily
  ;MSOIL2_6(::4,:,:)=MSOIL2_6_DAY
  ;MSOIL2_6(1::4,:,:)=MSOIL2_6_DAY
  ;MSOIL2_6(2::4,:,:)=MSOIL2_6_DAY
  ;MSOIL2_6(3::4,:,:)=MSOIL2_6_DAY

  f_msoil3=addfile(inFold+model+"_"+scenario+"_qsoil3_"+year+".nc","r")
  MSOIL3_6=f_msoil3->qsoil3(:,{10:80},{180:260})
  ;MSOIL3_6 = new((/ntime,nlat,nlon/),float) ; create a 6 hourly variable and repeat 4x daily
  ;MSOIL3_6(::4,:,:)=MSOIL3_6_DAY
  ;MSOIL3_6(1::4,:,:)=MSOIL3_6_DAY
  ;MSOIL3_6(2::4,:,:)=MSOIL3_6_DAY
  ;MSOIL3_6(3::4,:,:)=MSOIL3_6_DAY

  f_msoil4=addfile(inFold+model+"_"+scenario+"_qsoil4_"+year+".nc","r")
  MSOIL4_6=f_msoil4->qsoil4(:,{10:80},{180:260})
  ;MSOIL4_6 = new((/ntime,nlat,nlon/),float) ; create a 6 hourly variable and repeat 4x daily
  ;MSOIL4_6(::4,:,:)=MSOIL4_6_DAY
  ;MSOIL4_6(1::4,:,:)=MSOIL4_6_DAY
  ;MSOIL4_6(2::4,:,:)=MSOIL4_6_DAY
  ;MSOIL4_6(3::4,:,:)=MSOIL4_6_DAY

  ;printVarSummary(TSOIL1_6)
  ;printVarSummary(TSOIL2_6)
  ;printVarSummary(TSOIL3_6)
  ;printVarSummary(TSOIL4_6)
  ;printVarSummary(MSOIL4_6)
 
  f_sst=addfile(inFold+model+"_"+scenario+"_sst_"+year+".nc","r")
  SST_DAY=f_sst->sst_regrid(:,{10:80},{180:260}) 
  ;;;;;;;;; Bias correct sst
  fdelta = addfile(deltaFold+model+"_hist_1980_2014_sst_clim_0Z.nc","r")
  sst_delta=fdelta->sst_regrid
  SST6=SST_DAY+sst_delta

  ;SST6 = new((/ntime,nlat,nlon/),float) ; create a 6 hourly variable and repeat 4x daily
  ;SST6(::4,:,:)=BC_SSTDAY
  ;SST6(1::4,:,:)=BC_SSTDAY
  ;SST6(2::4,:,:)=BC_SSTDAY
  ;SST6(3::4,:,:)=BC_SSTDAY

;;;; fixed vars
 
  print("read invariant variables")
  ZSFC     = inOroLS->z_sfc({10:80},{180:260})
  ZSFC =ZSFC ;/9.81   ; convert to m
  printVarSummary(ZSFC)
  
  LMASK = int2flt(inLSM->landmask({10:80},{180:260}))
  printVarSummary(LMASK)
 
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; WRITE OUT DATA TO WRF INTERMEDIATE FORMAT (CALL FORTRAN SUBROUTINE VIA WRAPIT)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
  print("write out data to WRF intermediate files")

; Set the IM header information
; These are all passed to the write script as resources

  opt = True
  opt@map_source             = "ERA5 1 x 1"
  opt@projection             = 0
  opt@startloc               = "SWCORNER"
  opt@startlon               = doubletofloat(lon(0))
  opt@startlat               = doubletofloat(lat(0))
  opt@deltalon               = doubletofloat(lon(1)-lon(0))
  opt@deltalat               = doubletofloat(lat(1)-lat(0))
  print(doubletofloat(lat(1)-lat(0)))
  print(lon(1)-lon(0))
  
  opt@is_wind_earth_relative = False

; set the format to use for the date
  date_format  = "%Y-%N-%D_%H:00:0000000"       ; 24 chars exact for binary file
  date_format2 = "%Y-%N-%D_%H"                                  ; for filename
  yyyy_format  = "%Y"  ; for output directory


; Set up field specific header information
  FIELD_T       ="TT"
  UNITS_T       ="K"
  DESC_T        ="Temperature"

  FIELD_U       ="UU"
  UNITS_U       ="m s-1"
  DESC_U        ="Zonal Wind Speed"

  FIELD_V       ="VV"
  UNITS_V       ="m s-1"
  DESC_V        ="Meridional Wind Speed"

  FIELD_Q       ="SPECHUMD"
  UNITS_Q       ="kg kg-1"
  DESC_Q        ="Specific Humidity"

  FIELD_SLP     ="PMSL"
  UNITS_SLP     ="Pa"
  DESC_SLP      ="Sea level pressure"
  XLVL_SLP      = 201300.

  FIELD_PS      ="PSFC"
  UNITS_PS      ="Pa"
  DESC_PS       ="Surface pressure"

  FIELD_TSKIN6  ="SKINTEMP"
  UNITS_TSKIN6  ="K"
  DESC_TSKIN6   ="Skin Temperature"

  FIELD_SST6    ="SST"
  UNITS_SST6    ="K"; 25 chars exact
  DESC_SST6     ="Sea Surface Temperature"


  FIELD_TSOIL1_6="ST000010"
  UNITS_TSOIL1_6="K"
  DESC_TSOIL1_6 ="Soil Temperature 0-10 cm layer"

  FIELD_TSOIL2_6="ST010040"
  UNITS_TSOIL2_6="K"
  DESC_TSOIL2_6 ="Soil Temperature 10-40 cm layer"

  FIELD_TSOIL3_6="ST040100"
  UNITS_TSOIL3_6="K"
  DESC_TSOIL3_6 ="Soil Temperature 40-90 cm layer"

  FIELD_TSOIL4_6="ST100200"
  UNITS_TSOIL4_6="K"
  DESC_TSOIL4_6 ="Soil Temperature 90-160 cm layer"

  FIELD_MSOIL1_6="SM000010"
  UNITS_MSOIL1_6="fraction"
  DESC_MSOIL1_6 ="Soil Moisture 0-10 cm layer"

  FIELD_MSOIL2_6="SM010040"
  UNITS_MSOIL2_6="fraction"
  DESC_MSOIL2_6 ="Soil Moisture 10-40 cm layer"

  FIELD_MSOIL3_6="SM040100"
  UNITS_MSOIL3_6="fraction"
  DESC_MSOIL3_6 ="Soil Moisture 40-90 cm layer"

  FIELD_MSOIL4_6="SM100200"
  UNITS_MSOIL4_6="fraction"
  DESC_MSOIL4_6 ="Soil Moisture 90-160 cm layer"

  FIELD_LMASK   ="LANDSEA"
  UNITS_LMASK   ="proprtn"
  DESC_LMASK    ="Land/Sea Flag; 0=Ocean; 1=Land"

  FIELD_ZSFC    ="SOILHGT"
  UNITS_ZSFC    ="m"
  DESC_ZSFC     ="Terrain Elevation"


 IM_root_name="FILE"
 outDIR="/blue/dhingmire/IntermediateFiles/"+model+"/"+scenario+"/BC"
; Loop through each time period - do final calculations and write data to the IM format
  do TIM = 0,ntime-1 

    HDATE = cd_string(time(TIM), date_format)                        ; set dates
    OFILE = IM_root_name+":" + cd_string(time(TIM), date_format2)    ; figure the output file name so that we can clobber it
    yyyy  = cd_string(time(TIM), yyyy_format)                        ; figure out the year so that we can make directories
    print("HDATE= " + HDATE)
    system ("mkdir -p " + outDIR + "/" + yyyy)	               	     ; make the output directories
    system ("rm " + OFILE)                                           ; delete the file, so that we don't append to an existing file
    system ("rm " + outDIR + "/" +yyyy+ "/" + OFILE)                 ; delete the file, so that we don't append to an existing file


    opt@date = HDATE

    ; write any non-level variables (including treament of soil temp/moisture profiles as single levels each)
    ; Due to the fact that other programs will read these files, and there we assume the fields to in a in given order,
    ; these order of the writes below are import for this application

    opt@level = 200100.
    wrf_wps_write_int(IM_root_name,FIELD_LMASK,UNITS_LMASK,DESC_LMASK, LMASK(:,:),opt)
    wrf_wps_write_int(IM_root_name,FIELD_ZSFC,UNITS_ZSFC,DESC_ZSFC, ZSFC,opt)
    wrf_wps_write_int(IM_root_name,FIELD_TSKIN6,UNITS_TSKIN6,DESC_TSKIN6, TSKIN(TIM,:,:),opt)        
    wrf_wps_write_int(IM_root_name,FIELD_SST6,UNITS_SST6,DESC_SST6, SST6(TIM,:,:),opt)    
    wrf_wps_write_int(IM_root_name,FIELD_TSOIL1_6,UNITS_TSOIL1_6,DESC_TSOIL1_6, TSOIL1_6(TIM,:,:),opt) 
    wrf_wps_write_int(IM_root_name,FIELD_TSOIL2_6,UNITS_TSOIL2_6,DESC_TSOIL2_6, TSOIL2_6(TIM,:,:),opt) 
    wrf_wps_write_int(IM_root_name,FIELD_TSOIL3_6,UNITS_TSOIL3_6,DESC_TSOIL3_6, TSOIL3_6(TIM,:,:),opt) 
    wrf_wps_write_int(IM_root_name,FIELD_TSOIL4_6,UNITS_TSOIL4_6,DESC_TSOIL4_6, TSOIL4_6(TIM,:,:),opt) 
    wrf_wps_write_int(IM_root_name,FIELD_MSOIL1_6,UNITS_MSOIL1_6,DESC_MSOIL1_6, MSOIL1_6(TIM,:,:),opt) 
    wrf_wps_write_int(IM_root_name,FIELD_MSOIL2_6,UNITS_MSOIL2_6,DESC_MSOIL2_6, MSOIL2_6(TIM,:,:),opt) 
    wrf_wps_write_int(IM_root_name,FIELD_MSOIL3_6,UNITS_MSOIL3_6,DESC_MSOIL3_6, MSOIL3_6(TIM,:,:),opt) 
    wrf_wps_write_int(IM_root_name,FIELD_MSOIL4_6,UNITS_MSOIL4_6,DESC_MSOIL4_6, MSOIL4_6(TIM,:,:),opt) 
    wrf_wps_write_int(IM_root_name,FIELD_PS,UNITS_PS,DESC_PS, PS(TIM,:,:),opt) 

    opt@level = XLVL_SLP  ; Need a different level for SLP
    wrf_wps_write_int(IM_root_name,FIELD_SLP,UNITS_SLP,DESC_SLP, SLP(TIM,:,:),opt)                      

 
    ; Write each level of the 3D fields out separately
    reverseLev=lev
    print(reverseLev)
    do LEV=0,dimsizes(lev)-1

      opt@level = reverseLev(LEV)*100.
      wrf_wps_write_int(IM_root_name,FIELD_U,UNITS_U,DESC_U, U(TIM,LEV,:,:),opt)
      wrf_wps_write_int(IM_root_name,FIELD_V,UNITS_V,DESC_V, V(TIM,LEV,:,:),opt)
      wrf_wps_write_int(IM_root_name,FIELD_T,UNITS_T,DESC_T, T(TIM,LEV,:,:),opt)
      wrf_wps_write_int(IM_root_name,FIELD_Q,UNITS_Q,DESC_Q, Q(TIM,LEV,:,:),opt)

    end do 

    ; move the file to the outDIR directory
      print ("mv " + OFILE + "   " + outDIR + "/" +yyyy+ "/.")
      system ("mv " + OFILE + "   " + outDIR + "/" +yyyy+ "/.")
      print("  ")

     delete(HDATE)
     delete(OFILE)
  end do 
  
end
  
  
  
