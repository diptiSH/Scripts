load "$NCARG_ROOT/lib/ncarg/nclscripts/csm/gsn_code.ncl"
load "$NCARG_ROOT/lib/ncarg/nclscripts/wrf/WRFUserARW.ncl"



begin
;
; Make a list of all files we are interested in
  DATADir = "/blue/dhingmire/WRFOutputs/CUUPdate/outputs/"
  FILES = systemfunc (" ls -1 " + DATADir + "wrfout_d02_2017-01-01_00:00:00")
  numFILES = dimsizes(FILES)
  print("numFILES = " + numFILES)
  print(FILES)
  print (" ")
  print_clock("addingFile")
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
  a = addfiles(FILES+".nc","r")
  print_clock("addingFileDone")

  times = wrf_user_getvar(a,"times",-1)  ; get all times in the file
  ntimes = dimsizes(times)         ; number of times in the file
  print_clock("gettingSLP")
  slp = wrf_user_getvar(a,"slp",-1)    ; slp
  printVarSummary(slp)
  print_clock("SLPDone")
  print_clock("ReadingTC3D")
  tc = wrf_user_getvar(a,"tc",-1)      ; 3D tc
  print_clock("Reading3DTC done") 
  u  = wrf_user_getvar(a,"ua",-1)      ; 3D U at mass points
  v  = wrf_user_getvar(a,"va",-1)      ; 3D V at mass points
  z  = wrf_user_getvar(a,"z",-1)       ; Full model Height (m)
  p  = wrf_user_getvar(a, "pressure",-1) ; pressure is our vertical coordinate

  gp = wrf_user_getvar(a,"geopt",-1)       ; Full model geopotential  (m2/s2)
  cfrac = wrf_user_getvar(a,"cfrac",-1)    ; cloud fractionus
  SNOWH = wrf_user_getvar(a,"SNOWH",-1)    ; SNOWDEPth
  SNOW  = wrf_user_getvar(a,"SNOW",-1)    ; SNOW
  xlat = wrf_user_getvar(a,"lat",-1)    ; lat
  xlon  = wrf_user_getvar(a,"lon",-1)    ; lon
  time = wrf_user_getvar(a,"XTIME",-1)    ; lon 
  printVarSummary(SNOWH)
  printVarSummary(SNOW)
  printVarSummary(tc)
  printVarSummary(u)
  printVarSummary(v)
  printVarSummary(z)
  printVarSummary(gp)
  printVarSummary(cfrac)

exit
  ; The specific pressure levels that we want the data interpolated to.
  pressure_levels = (/1000, 850., 700., 500., 300./)   ; pressure levels to plot
  nlevels         = dimsizes(pressure_levels)     ; number of pressure levels
  print_clock("interpolationStr")
  tc_500 = wrf_user_intrp3d(tc,p,"h",pressure_levels(3),0.,False)
  print_clock("interpolationEnd")
  gp_500 = wrf_user_intrp3d(gp,p,"h",pressure_levels(3),0.,False)
  printVarSummary(gp_500)
  printVarSummary(tc_500)  
  printVarSummary(xlat)
  printVarSummary(xlon)
  lat=fspan(34,65,125)
  lon=fspan(-155,-115,161)
  lat@units = "degrees_north"
  lon@units = "degrees_east"  
  print(lat)
  print(lon)
  lat!0    = "lat"                      ; assign named dimensions
  lon!0    = "lon"
  print_clock("interpolation_start")
  gp_500_rgd  = rcm2rgrid_Wrap(xlat(0,:,:),xlon(0,:,:),gp_500,lat,lon,0)
  ;gp_500_rgd!1    = "lat"                      ; assign named dimensions
  ;gp_500_rgd!2    = "lon"
   gp_500_rgd!0    = "time"
   gp_500_rgd&time    = time
  slp_rgd = rcm2rgrid_Wrap(xlat(0,:,:),xlon(0,:,:),slp,lat,lon,0)
  print_clock("interFinish")
  printVarSummary(gp_500_rgd)
  ;print(gp_500_rgd&lat)
  ;printVarSummary(gp_500)
  system("/bin/rm -f regrid_wrf.nc")   ; remove regrid_wrf.ncany pre-existing file
  ncdf = addfile("regrid_wrf.nc" ,"c")  ; open output netCDF filei
  ncdf->gp_500 = gp_500_rgd                         ; 2D 
  ncdf->slp = slp_rgd
  print_clock("Finish")
  printVarSummary(time)
end
