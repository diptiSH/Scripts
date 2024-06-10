load "$NCARG_ROOT/lib/ncarg/nclscripts/csm/gsn_code.ncl"
load "$NCARG_ROOT/lib/ncarg/nclscripts/wrf/WRFUserARW.ncl"
;;;;;;
;https://www.ncl.ucar.edu/Document/Functions/WRF_arw/wrf_user_getvar.shtml
;https://www.ncl.ucar.edu/Document/Functions/WRF_arw/wrf_user_interp_level.shtml
;;;;;

begin

;print_clock("Start")

;;;;; addfile
inFile=inputfold+inputF  
inF = addfiles(inFile,"r")
;print(inF)

;;;;;;; read required variables
;;;; surface
slp      = wrf_user_getvar(inF,"slp",-1)    ; slp
t2       = wrf_user_getvar(inF,"T2",-1)    ; t2m
td2      = wrf_user_getvar(inF,"td2",-1)    ; td2
u10      = wrf_user_getvar(inF,"U10",-1)    ; u10
v10      = wrf_user_getvar(inF,"V10",-1)    ; v10
q2       = wrf_user_getvar(inF,"Q2",-1)    ; q2m
sp       = wrf_user_getvar(inF,"PSFC",-1)    ; sp
rainc    = wrf_user_getvar(inF,"RAINC",-1)    ; rainc
rainnc   = wrf_user_getvar(inF,"RAINNC",-1)    ; rainnc
swdown   = wrf_user_getvar(inF,"SWDOWN",-1)    ; swdown
glw      = wrf_user_getvar(inF,"GLW",-1)    ; glw
hfx      = wrf_user_getvar(inF,"HFX",-1)    ; hfx
lh       = wrf_user_getvar(inF,"LH",-1)    ; lh
olr      = wrf_user_getvar(inF,"OLR",-1)    ; olr
snow     = wrf_user_getvar(inF,"SNOW",-1)    ; snow

;;; required for regriding

xlat = wrf_user_getvar(inF,"lat",-1)    ; lat
xlon  = wrf_user_getvar(inF,"lon",-1)    ; lon
time = wrf_user_getvar(inF,"XTIME",-1)    ; lon


;;;;;;;;;;;;;;;;;; interpolate to ERA5 grid
lat=fspan(10,80,281)
lon=fspan(-180,-90,361)
lat@units = "degrees_north"
lon@units = "degrees_east"
lat!0    = "lat"                      ; assign named dimensions
lon!0    = "lon"

;;;;; interpolate 3D vars
t2_rgd = rcm2rgrid_Wrap(xlat(0,:,:),xlon(0,:,:),t2,lat,lon,0)
q2_rgd = rcm2rgrid_Wrap(xlat(0,:,:),xlon(0,:,:),q2,lat,lon,0)
slp_rgd = rcm2rgrid_Wrap(xlat(0,:,:),xlon(0,:,:),slp,lat,lon,0)
;printVarSummary(slp_rgd)
td2_rgd = rcm2rgrid_Wrap(xlat(0,:,:),xlon(0,:,:),td2,lat,lon,0)
u10_rgd = rcm2rgrid_Wrap(xlat(0,:,:),xlon(0,:,:),u10,lat,lon,0)
v10_rgd = rcm2rgrid_Wrap(xlat(0,:,:),xlon(0,:,:),v10,lat,lon,0)
sp_rgd = rcm2rgrid_Wrap(xlat(0,:,:),xlon(0,:,:),sp,lat,lon,0)
;printVarSummary(slp_rgd)
rainc_rgd = rcm2rgrid_Wrap(xlat(0,:,:),xlon(0,:,:),rainc,lat,lon,0)
rainnc_rgd = rcm2rgrid_Wrap(xlat(0,:,:),xlon(0,:,:),rainnc,lat,lon,0)
swdown_rgd = rcm2rgrid_Wrap(xlat(0,:,:),xlon(0,:,:),swdown,lat,lon,0)
glw_rgd = rcm2rgrid_Wrap(xlat(0,:,:),xlon(0,:,:),glw,lat,lon,0)
hfx_rgd = rcm2rgrid_Wrap(xlat(0,:,:),xlon(0,:,:),hfx,lat,lon,0)
lh_rgd = rcm2rgrid_Wrap(xlat(0,:,:),xlon(0,:,:),lh,lat,lon,0)
olr_rgd = rcm2rgrid_Wrap(xlat(0,:,:),xlon(0,:,:),olr,lat,lon,0)
snow_rgd = rcm2rgrid_Wrap(xlat(0,:,:),xlon(0,:,:),snow,lat,lon,0)


q2_rgd!0    = "time"
q2_rgd&time    = time
t2_rgd!0    = "time"
t2_rgd&time    = time
slp_rgd!0    = "time"
slp_rgd&time    = time
td2_rgd!0    = "time"
td2_rgd&time    = time
u10_rgd!0    = "time"
u10_rgd&time    = time
v10_rgd!0    = "time"
v10_rgd&time    = time
sp_rgd!0    = "time"
sp_rgd&time    = time
rainc_rgd!0    = "time"
rainc_rgd&time    = time
rainnc_rgd!0    = "time"
rainnc_rgd&time    = time
swdown_rgd!0    = "time"
swdown_rgd&time    = time
glw_rgd!0    = "time"
glw_rgd&time    = time
hfx_rgd!0    = "time"
hfx_rgd&time    = time
lh_rgd!0    = "time"
lh_rgd&time    = time
olr_rgd!0    = "time"
olr_rgd&time    = time
snow_rgd!0    = "time"
snow_rgd&time    = time


;;;;;;;;;;;;;;;;;;;;;;;;;;; wriitoutput nc
outFile=outputfold+"Surf_"+inputF             ;"/blue/dhingmire/WRFOutputs/2017_aer_opt/ncl_extract/"
system("/bin/rm -f "+outFile)   ; remove regrid_wrf.ncany pre-existing file
ncdf = addfile(outFile+".nc" ,"c")  ; open output netCDF file

;;;;; 3D
  ncdf->q2 = q2_rgd
  ncdf->t2 = t2_rgd
  ncdf->slp = slp_rgd
  ncdf->td2 = td2_rgd
  ncdf->u10 = u10_rgd
  ncdf->v10 = v10_rgd
  ncdf->sp = sp_rgd
  ncdf->rainc = rainc_rgd
  ncdf->rainnc = rainnc_rgd
  ncdf->swdown = swdown_rgd
  ncdf->glw = glw_rgd
  ncdf->hfx = hfx_rgd
  ncdf->lh = lh_rgd
  ncdf->olr = olr_rgd
  ncdf->snow = snow_rgd



end
