#### Script to run ncl file that extract and regrid to ERA5 grid  WRFoutputs

import subprocess as sp
import json
import os
import sys
import multiprocessing as mp


expFold='gribAug-Oct2016'# 'ERA5_SST_aer_opt2_mp8_qnudge'
inputfold='/blue/dhingmire/WRFOutputs/'+expFold
outputfold='/blue/dhingmire/NCL_WRFExtracts/'+expFold


def runNcl(file):
	inputfold='/blue/dhingmire/WRFOutputs/'+expFold
	outputfold='/blue/dhingmire/NCL_WRFExtracts/'+expFold
	cmd=f'conda run -n ncl_stable ncl  extract_surfWRFOut.ncl \'inputfold="{inputfold}/"\' \'outputfold="{outputfold}/"\' \'inputF="{file}"\' '
	print(cmd)
	sp.run(cmd, shell=True)

if __name__ == '__main__':
	if not  os.path.exists(outputfold):
		print('create folder')
		os.makedirs(outputfold)

		#runNcl('wrfout_d02_2017-04-30_00:00:00')
	files = os.listdir(inputfold)
	with mp.Pool(processes = 64) as p:
		p.map(runNcl,  files)

