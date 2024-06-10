load "$NCARG_ROOT/lib/ncarg/nclscripts/csm/gsn_code.ncl"
load "$NCARG_ROOT/lib/ncarg/nclscripts/wrf/WRFUserARW.ncl"
;;;;;;
;https://www.ncl.ucar.edu/Document/Functions/WRF_arw/wrf_user_getvar.shtml
;https://www.ncl.ucar.edu/Document/Functions/WRF_arw/wrf_user_interp_level.shtml
;;;;;

begin

;print_clock("Start")

;;;;; addfile
;inputF="wrfout_d02_1981-06-01_00:00:00"
;inFile= "/blue/dhingmire/Prod_Outputs/ERA5/1980/d2/"+inputF ;inputF=wrfout_d02_1981-06-01_00:00:00";inputfold+inputF

inFile=inputfold+inputF
inF = addfiles(inFile,"r")


;;; required for regriding

xlat = wrf_user_getvar(inF,"lat",-1)    ; lat
xlon  = wrf_user_getvar(inF,"lon",-1)    ; lon
time = wrf_user_getvar(inF,"XTIME",-1)    ; lon
;;;; 3D variables
p_o  = wrf_user_getvar(inF, "pressure",-1) ; pressure is our vertical coordinate

;;;;;;;;;; get Vars at various levels
plevs=(/1000, 925,  850, 800, 700, 600, 500, 400, 300, 250/)
Opt                = True
Opt@extrapolate      = True

tim=-1
uvm = wrf_user_getvar(inF,"uvmet",tim)         
        ; umet and vmet averaged to mass points
        ; This is a 4D array where
        ; uvm(0,:,:,:) is umet, and
        ; uvm(1,:,:,:) is vmet, and
        ; This function rotate winds to earth coord.
u_o=uvm(0,:,:,:,:)
u_o@long_name="Zonal wind u"
v_o=uvm(1,:,:,:,:)
v_o@long_name="Meridional wind v"
;printVarSummary(uvm)
;printVarSummary(u_o)
;printVarSummary(v_o)

t_o  = wrf_user_getvar(inF,"tk",-1)       ; temp t (K)
rh_o  = wrf_user_getvar(inF,"rh",-1)       ; q
gp_o = wrf_user_getvar(inF,"geopt",-1)       ; Full model geopotential  (m2/s2)
w_o  = wrf_user_getvar(inF,"wa",-1)      ; 3D W at mass points
q_o  = wrf_user_getvar(inF,"QVAPOR",-1)


;;;;;;;;;;;;;;;;;; interpolate to ERA5 grid
lat=fspan(28,66,153)
lon=fspan(-158,-105,213)
lat@units = "degrees_north"
lon@units = "degrees_east"
lat!0    = "lat"                      ; assign named dimensions
lon!0    = "lon"
vert_coord       = "pressure"

Opt@field_type="none"
u = wrf_user_vert_interp(inF,u_o,vert_coord,plevs,Opt)
Opt@field_type="none"
v = wrf_user_vert_interp(inF,v_o,vert_coord,plevs,Opt)
Opt@field_type="none"
w = wrf_user_vert_interp(inF,w_o,vert_coord,plevs,Opt)
Opt@field_type="none"
rh = wrf_user_vert_interp(inF,rh_o,vert_coord,plevs,Opt)
Opt@field_type="none"
q = wrf_user_vert_interp(inF,q_o,vert_coord,plevs,Opt)
Opt@field_type="t"
t = wrf_user_vert_interp(inF,t_o,vert_coord,plevs,Opt)
Opt@field_type="ght"
gp = wrf_user_vert_interp(inF,gp_o,vert_coord,plevs,Opt)
;v = wrf_user_interp__vert_interp(v_o,p_o,plevs,Opt)
;w = wrf_user_interp__vert_interp(w_o,p_o,plevs,Opt)
;t = wrf_user_interp__vert_interp(t_o,p_o,plevs,Opt)
;rh = wrf_user_interp__vert_interp(rh_o,p_o,plevs,Opt)
;gp = wrf_user_interp__vert_interp(gp_o,p_o,plevs,Opt)
;q  = wrf_user_interp__vert_interp(q_o,p_o,plevs,Opt)


;printVarSummary(u)
;printVarSummary(v)

;;;;; interpolate 4D vars
u_rgd = rcm2rgrid_Wrap(xlat(0,:,:),xlon(0,:,:),u,lat,lon,0)
u_rgd!0    = "time"
u_rgd&time    = time

;printVarSummary(u_rgd)

v_rgd = rcm2rgrid_Wrap(xlat(0,:,:),xlon(0,:,:),v,lat,lon,0)
v_rgd!0    = "time"
v_rgd&time    = time


w_rgd = rcm2rgrid_Wrap(xlat(0,:,:),xlon(0,:,:),w,lat,lon,0)
w_rgd!0    = "time"
w_rgd&time    = time

t_rgd = rcm2rgrid_Wrap(xlat(0,:,:),xlon(0,:,:),t,lat,lon,0)
t_rgd!0    = "time"
t_rgd&time    = time

rh_rgd = rcm2rgrid_Wrap(xlat(0,:,:),xlon(0,:,:),rh,lat,lon,0)
rh_rgd!0    = "time"
rh_rgd&time    = time

gp_rgd = rcm2rgrid_Wrap(xlat(0,:,:),xlon(0,:,:),gp,lat,lon,0)
gp_rgd!0    = "time"
gp_rgd&time    = time

q_rgd = rcm2rgrid_Wrap(xlat(0,:,:),xlon(0,:,:),q,lat,lon,0)
q_rgd!0    = "time"
q_rgd&time    = time


outputfold="/blue/dhingmire/Processed_data/ERA5/u/"
;;;;;;;;;;;;;;;;;;;;;;;;;;; wriitoutput nc
outFile=outputfold+inputF             ;"/blue/dhingmire/WRFOutputs/2017_aer_opt/ncl_extract/"
system("/bin/rm -f "+outFile)   ; remove regrid_wrf.ncany pre-existing file
ncdf = addfile(outFile+".nc" ,"c")  ; open output netCDF file
  ncdf->u = u_rgd
  

outputfold="/blue/dhingmire/Processed_data/ERA5/v/"
;;;;;;;;;;;;;;;;;;;;;;;;;;; wriitoutput nc
outFile=outputfold+inputF             ;"/blue/dhingmire/WRFOutputs/2017_aer_opt/ncl_extract/"
system("/bin/rm -f "+outFile)   ; remove regrid_wrf.ncany pre-existing file
ncdf = addfile(outFile+".nc" ,"c")  ; open output netCDF file
  ncdf->v = v_rgd

outputfold="/blue/dhingmire/Processed_data/ERA5/w/"
;;;;;;;;;;;;;;;;;;;;;;;;;;; wriitoutput nc
outFile=outputfold+inputF             ;"/blue/dhingmire/WRFOutputs/2017_aer_opt/ncl_extract/"
system("/bin/rm -f "+outFile)   ; remove regrid_wrf.ncany pre-existing file
ncdf = addfile(outFile+".nc" ,"c")  ; open output netCDF file
  ncdf->w = w_rgd

outputfold="/blue/dhingmire/Processed_data/ERA5/t/"
;;;;;;;;;;;;;;;;;;;;;;;;;;; wriitoutput nc
outFile=outputfold+inputF             ;"/blue/dhingmire/WRFOutputs/2017_aer_opt/ncl_extract/"
system("/bin/rm -f "+outFile)   ; remove regrid_wrf.ncany pre-existing file
ncdf = addfile(outFile+".nc" ,"c")  ; open output netCDF file
  ncdf->t = t_rgd


outputfold="/blue/dhingmire/Processed_data/ERA5/rh/"
;;;;;;;;;;;;;;;;;;;;;;;;;;; wriitoutput nc
outFile=outputfold+inputF             ;"/blue/dhingmire/WRFOutputs/2017_aer_opt/ncl_extract/"
system("/bin/rm -f "+outFile)   ; remove regrid_wrf.ncany pre-existing file
ncdf = addfile(outFile+".nc" ,"c")  ; open output netCDF file
  ncdf->rh = rh_rgd

outputfold="/blue/dhingmire/Processed_data/ERA5/gp/"
;;;;;;;;;;;;;;;;;;;;;;;;;;; wriitoutput nc
outFile=outputfold+inputF             ;"/blue/dhingmire/WRFOutputs/2017_aer_opt/ncl_extract/"
system("/bin/rm -f "+outFile)   ; remove regrid_wrf.ncany pre-existing file
ncdf = addfile(outFile+".nc" ,"c")  ; open output netCDF file
  ncdf->gp = gp_rgd

outputfold="/blue/dhingmire/Processed_data/ERA5/q/"
;;;;;;;;;;;;;;;;;;;;;;;;;;; wriitoutput nc
outFile=outputfold+inputF             ;"/blue/dhingmire/WRFOutputs/2017_aer_opt/ncl_extract/"
system("/bin/rm -f "+outFile)   ; remove regrid_wrf.ncany pre-existing file
ncdf = addfile(outFile+".nc" ,"c")  ; open output netCDF file
  ncdf->q = q_rgd



end


