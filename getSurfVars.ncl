begin
;;; constants
writefolder="/blue/dhingmire/CMIP6_WRFIn/"+model+"/"+scenario+"/InputWRF/"

f_orog = addfile("orog_fx_CESM2_historical_r11i1p1f1_gn.nc","r")
z_sfc = f_orog->orog

f_sftlf = addfile("sftlf_fx_CESM2_historical_r11i1p1f1_gn.nc","r")
landsea = f_sftlf->sftlf
lat_cam = f_sftlf->lat
lon_cam = f_sftlf->lon

hyamIn=addfile("hyam.nc","r")
hyam = hyamIn->hyam

hybmIn=addfile("hybm.nc","r")
hybm = hybmIn->hybm


p0=100000.0
g = 9.81
T0 = 273.15


;;; soil moisture
f_mrsol=addfile("/blue/dhingmire/CMIP6_WRFIn/"+model+"/"+scenario+"/mrsol/"+model+"_"+scenario+"_mrsol_"+year+".nc","r")
qsoil = f_mrsol->mrsol(:,:,:,:)
 soil_depth = doubletofloat(f_mrsol->depth)

;Soil Moisture [kg/m2]
 qsoil000010 = qsoil(:,0,:,:)
 qsoil010040 = qsoil(:,1,:,:)
 qsoil040090 = qsoil(:,2,:,:)
 qsoil090160 = qsoil(:,3,:,:)

 ;Convert to a fraction -- divide by deltaz of GCM
 ;Depth of water divided by depth of layer [unitless]
 qsoil1 = qsoil000010 / (soil_depth(1) - soil_depth(0)) / 1000. ;[m water m dz]
 qsoil2 = qsoil010040 / (soil_depth(2) - soil_depth(1)) / 1000.
 qsoil3 = qsoil040090 / (soil_depth(3) - soil_depth(2)) / 1000.
 qsoil4 = qsoil090160 / (soil_depth(4) - soil_depth(3)) / 1000.


copy_VarCoords(qsoil000010,qsoil1)
copy_VarCoords(qsoil010040,qsoil2)
copy_VarCoords(qsoil040090,qsoil3)
copy_VarCoords(qsoil090160,qsoil4)

;;; soil temperature
f_tsl=addfile("/blue/dhingmire/CMIP6_WRFIn/"+model+"/"+scenario+"/tsl/"+model+"_"+scenario+"_tsl_"+year+".nc","r")

tsoil = f_tsl->tsl(:,:,:,:)
tsoil = where(tsoil.lt.173.,285.,tsoil)
tsoil = where(tsoil.gt.373.0,285.,tsoil)

;Soil temperature
 tsoil1 = tsoil(:,0,:,:)
 tsoil2 = tsoil(:,1,:,:)
 tsoil3 = tsoil(:,2,:,:)
 tsoil4 = tsoil(:,3,:,:)

;printVarSummary(tsoil1)
;printVarSummary(qsoil4)


;;; get surf pressure and mslp
 taIn=addfile("/blue/dhingmire/CMIP6_WRFIn/"+model+"/"+scenario+"/ta/"+model+"_"+scenario+"_ta_"+year+".nc","r")

ps=taIn->ps
ta=taIn->ta(:,::-1,:,:)

;Derived 3-D and 2-D variables (6-h)
;Compute the full pressure at mass points
 p = pres_hybrid_ccm(ps,p0,hyam,hybm)
 copy_VarCoords(ta,p)

dims=dimsizes(ta)
nz_atmos=dims(1)
print(nz_atmos)

;Compute slp using ECMWF formulation (6-h)
 pmsl = pslec(ta(:,nz_atmos-1,:,:),z_sfc*g,ps,p(:,nz_atmos-1,:,:))
copy_VarCoords(ps,pmsl)

;printVarSummary(ps)
;printVarSummary(pmsl)


;;; SST, TSKIN 

f_tos=addfile("/blue/dhingmire/CMIP6_WRFIn/"+model+"/"+scenario+"/tos/"+model+"_"+scenario+"_tos_"+year+".nc","r")
 sst = f_tos->tos(:,:,:) + T0
 lat_gx1v7 = f_tos->lat
 lon_gx1v7 = f_tos->lon


f_tslsi=addfile("/blue/dhingmire/CMIP6_WRFIn/"+model+"/"+scenario+"/tslsi/"+model+"_"+scenario+"_tslsi_"+year+".nc","r")
tskin_land = f_tslsi->tslsi(:,:,:)

;Now to merge sst and tskin_land

 ;Regrid sst from gx1v7 grid to CAM grid
 Opt                 = True                     ; Regridding optioins
 ;Opt@SrcGridMask = where(ismissing(sst),0,1)    ; Mask
 ;Opt@SrcRegional     = True
 ;Opt@DstRegional     = True
 Opt@SrcGridType = "curvilinear"
 Opt@DstGridType = "rectilinear"
 Opt@SrcFileName     = "cesm2_MPAS_ESMF"+year+".nc"           ; output files
 Opt@DstFileName     = "cesm2_World_SCRIP"+year+".nc"
 Opt@WgtFileName     = "cesm2_MPAS_2_World"+year+".nc"
 Opt@ForceOverwrite  = True
 Opt@SrcGridLat      = lat_gx1v7   ;source grid
 Opt@SrcGridLon      = lon_gx1v7
 Opt@DstGridLat    = lat_cam
 Opt@DstGridLon    = lon_cam
 Opt@Debug         = False
 Opt@SkipDstGrid   = False
 Opt@SkipWgtGen    = False

sst_regrid = ESMF_regrid(sst,Opt)
 delete(Opt)
copy_VarCoords(tskin_land,sst_regrid)

;Now merge with tskin_land

 tdlandSea=conform_dims(dimsizes(sst_regrid), landsea, (/1,2/))
;printVarSummary(tdlandSea)
;printVarSummary(sst_regrid)
;printVarSummary(tskin_land)

 tskin = where(tdlandSea.eq.0,sst_regrid,tskin_land)
 landmask = where(landsea.eq.0,0,1)
 landmask = tointeger(landmask)
copy_VarCoords(z_sfc,landmask)
copy_VarCoords(tskin_land,tskin)                                           


;;;; write soil moisture and temp, ps, psl
ncdf1 = addfile(writefolder+model+"_"+scenario+"_tsoil1_"+year+".nc" ,"c")  ; open output netCDF file
filedimdef(ncdf1,"time",-1,True)
ncdf1->tsoil1 = tsoil1                         ; 3D

ncdf2 = addfile(writefolder+model+"_"+scenario+"_tsoil2_"+year+".nc" ,"c")  ; open output netCDF file
filedimdef(ncdf2,"time",-1,True)
ncdf2->tsoil2 = tsoil2

ncdf3 = addfile(writefolder+model+"_"+scenario+"_tsoil3_"+year+".nc" ,"c")  ; open output netCDF file
filedimdef(ncdf3,"time",-1,True)
ncdf3->tsoil3 = tsoil3                         ; 3D

ncdf4 = addfile(writefolder+model+"_"+scenario+"_tsoil4_"+year+".nc" ,"c")  ; open output netCDF file
filedimdef(ncdf4,"time",-1,True)
ncdf4->tsoil4 = tsoil4

qncdf1 = addfile(writefolder+model+"_"+scenario+"_qsoil1_"+year+".nc","c")  ; open output netCDF file
filedimdef(qncdf1,"time",-1,True)
qncdf1->qsoil1 = qsoil1                         ; 3D

qncdf2 = addfile(writefolder+model+"_"+scenario+"_qsoil2_"+year+".nc" ,"c")  ; open output netCDF file
filedimdef(qncdf2,"time",-1,True)
qncdf2->qsoil2 = qsoil2

qncdf3 = addfile(writefolder+model+"_"+scenario+"_qsoil3_"+year+".nc" ,"c")  ; open output netCDF file
filedimdef(qncdf3,"time",-1,True)
qncdf3->qsoil3 = qsoil3                         ; 3D

qncdf4 = addfile(writefolder+model+"_"+scenario+"_qsoil4_"+year+".nc","c")  ; open output netCDF file
filedimdef(qncdf4,"time",-1,True)
qncdf4->qsoil4 = qsoil4

ncdfPs = addfile(writefolder+model+"_"+scenario+"_ps_"+year+".nc" ,"c")  ; open output netCDF file
filedimdef(ncdfPs,"time",-1,True)
ncdfPs->ps = ps                         ; 3D

ncdfPsl = addfile(writefolder+model+"_"+scenario+"_pmsl_"+year+".nc", "c")  ; open output netCDF file
filedimdef(ncdfPsl,"time",-1,True)
ncdfPsl->pmsl = pmsl

ncdftskin = addfile(writefolder+model+"_"+scenario+"_tskin_"+year+".nc" ,"c")  ; open output netCDF file
filedimdef(ncdftskin,"time",-1,True)
ncdftskin->tskin = tskin                         ; 3D

ncdflsm= addfile(writefolder+model+"_"+scenario+"_lsm_"+year+".nc" ,"c")  ; open output netCDF file
ncdflsm->landmask = landmask

ncdfsst = addfile(writefolder+model+"_"+scenario+"_sst_"+year+".nc" ,"c")  ; open output netCDF file
filedimdef(ncdfsst,"time",-1,True)
ncdfsst->sst_regrid = sst_regrid                         ; 3D

ncdfzsfc = addfile(writefolder+model+"_"+scenario+"_zsfc_"+year+".nc" ,"c")  ; open output netCDF file
ncdfzsfc->z_sfc = z_sfc

end
