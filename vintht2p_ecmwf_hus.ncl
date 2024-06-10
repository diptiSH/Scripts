load "$NCARG_ROOT/lib/ncarg/nclscripts/csm/gsn_code.ncl"
load "$NCARG_ROOT/lib/ncarg/nclscripts/csm/gsn_csm.ncl"
load "$NCARG_ROOT/lib/ncarg/nclscripts/contrib/cd_string.ncl"
load "$NCARG_ROOT/lib/ncarg/nclscripts/csm/contributed.ncl"

begin

;;;; read in year,scenario and model as input

;;;; constants
P0mb = 1000.0
varflg=0      ;A scalar integer indicating which variable to interpolate: 1 = temperature, -1 = geopotential height, 0 = all others.
intyp = 1                             ; 1=linear, 2=log, 3=log-log
kxtrp = True                          ; True=extrapolate
 lev_p   = tofloat((/1000,975,950,925,900, \
           850,800,750,700, \
           650,600,550,500, \
           450,400,350,300, \
           250,200,150,100, \
           70, 50, 30, 10/))


oroLSF="orog_fx_CESM2_historical_r11i1p1f1_gn.nc"

  print("open invriant orography and LandSeaMask file")
  inOroLS=addfile(oroLSF,"r") ; 'invariant data'

 print("read invariant variables")
  PHIS = inOroLS->orog*9.81 ; m to m2/s2

printVarSummary(PHIS)

hyamIn=addfile("hyam.nc","r")
hyam = hyamIn->hyam
printVarSummary(hyam)

hybmIn=addfile("hybm.nc","r")
hybm = hybmIn->hybm
printVarSummary(hybm)

;;;;; 

   ; read bottom temperature  
     taIn=addfile("/blue/dhingmire/CMIP6_WRFIn/"+model+"/"+scenario+"/ta/"+model+"_"+scenario+"_ta_"+year+".nc","r")
     tbot = taIn->ta(:,0,:,:)

     ; read variable
     varIn=addfile("/blue/dhingmire/CMIP6_WRFIn/"+model+"/"+scenario+"/hus/"+model+"_"+scenario+"_hus_"+year+".nc","r")
     var=varIn->hus(:,:,:,:)   ; It is top to bottom unlike temp which needs to be inverted

     ; read surf pressure
     PSFC=varIn->ps

     ;interpolate
     hus     = vinth2p_ecmwf(var, hyam,hybm, lev_p ,PSFC, intyp, P0mb, \
                 1,kxtrp,varflg,tbot,PHIS)
     ;printVarSummary(tbot)

      ; write output to file

       ncdf = addfile("/blue/dhingmire/CMIP6_WRFIn/"+model+"/"+scenario+"/InputWRF/"+model+"_"+scenario+"_hus_"+year+".nc","c")

     
 ; explicitly declare file definition mode. Improve efficiency.
 setfileoption(ncdf,"DefineMode",True)
 ;Define the file dimensions, NOTE that both dimensions are unlimited.
 dimNames = (/"time", "lev_p","lat", "lon"/)
 dimSizes = (/    -1,     25, 192, 288/)
 dimUnlim = (/  True,   False, False, False/)
 filedimdef(ncdf, dimNames, dimSizes, dimUnlim)

 time=taIn->time
 lat=taIn->lat
 lon=taIn->lon
 lev_p=hus&lev_p
 lev_p!0="lev_p"
lev_p&lev_p=lev_p
lev_p@standard_name = "level"
  lev_p@long_name = "pressure level"
  lev_p@units =  "Pa"
  lev_p@axis = "z"


hus!0 = "time"
 hus!1 = "lev_p"
hus!2="lat"
hus!3="lon"

print("Defining file variables")
 filevardef(ncdf,"time","double","time")
 filevardef(ncdf,"lat","double","lat")
 filevardef(ncdf,"lon","double","lon")
 filevardef(ncdf,"lev_p","float","lev_p")
 filevardef(ncdf,"hus","float",(/"time","lev_p","lat","lon"/))


print("Defining file variable attributes")
 tatts = True
 tatts@long_name = time@long_name
 tatts@units = time@units
 tatts@calendar=time@calendar
 tatts@axis=time@axis
 filevarattdef(ncdf,"time",tatts)

 latatts = True
 latatts@long_name = lat@long_name
 latatts@units = lat@units
 latatts@axis=lat@axis
 filevarattdef(ncdf,"lat",latatts)

 lonatts = True
 lonatts@long_name = lon@long_name
 lonatts@units = lon@units
 lonatts@axis=lon@axis
 filevarattdef(ncdf,"lon",lonatts)

 levatts = True
 levatts@long_name = lev_p@long_name
 levatts@units = lev_p@units
 levatts@axis=lev_p@axis
 filevarattdef(ncdf,"lev_p",levatts)


 taatts = 0.0
 taatts@long_name = "Specific Humidity"
 taatts@units = "kg/kg"
 taatts@_FillValue = 1e32
 filevarattdef(ncdf,"hus",taatts)
 ncdf->lat = (/lat/)
ncdf->lon=(/lon/)
ncdf->lev_p=(/lev_p/)

ntim=dimsizes( time)
print(ntim)

;Loop through time, and write out the data (like integrating a model).
 print("Looping across time (" + ntim + ")")
 do n = 0, ntim-1
    ncdf->time(n) = (/time(n)/)
    ncdf->hus(n,:,:,:) = (/hus(n,:,:,:)/)
 end do
 
end
