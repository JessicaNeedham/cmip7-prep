#!/bin/bash

module purge
module load ESMF/8.6.0-foss-2023a
module load Miniforge3/24.1.2-0
conda deactivate
source deactivate
conda activate /projects/NS9560K/diagnostics/cmordev_env_312/
pip install -e .
export PYTHONPATH=/nird/datalake/NS9560K/jessica/cmip7-prep/src/cmip7_prep/src:$PYTHONPATH


### For 1pct CO2 run just the monthly
### CTRL
python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/CTRL/mon_files --resolution regular --frequency mon --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized/CTRL --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml

python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/CTRL/yr_files --resolution regular --frequency yr --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized/CTRL --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars_yr.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml

### BGC
python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/BGC/mon_files --resolution regular --frequency mon --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized/BGC --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml

python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/BGC/yr_files --resolution regular --frequency yr --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized/BGC --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars_yr.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml

### COU
python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/COU/mon_files --resolution regular --frequency mon --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized/COU --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml

python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/COU/yr_files --resolution regular --frequency yr --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized/COU --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars_yr.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml

### RAD
python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/RAD/mon_files --resolution regular --frequency mon --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized/RAD --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml

python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/RAD/yr_files --resolution regular --frequency yr --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized/RAD --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars_yr.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml

### nofire ctrl
python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/nofire-CTRL/mon_files --resolution regular --frequency mon --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized-nofire/nofire-CTRL --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml

python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/nofire-CTRL/yr_files --resolution regular --frequency yr --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized-nofire/nofire-CTRL --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars_yr.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml

### nofire bgc
python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/nofire-BGC/mon_files --resolution regular --frequency mon --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized-nofire/nofire-BGC --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml

python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/nofire-BGC/yr_files --resolution regular --frequency yr --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized-nofire/nofire-BGC --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars_yr.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml

### nofire cou
python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/nofire-COU/mon_files --resolution regular --frequency mon --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized-nofire/nofire-COU --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml

python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/nofire-COU/yr_files --resolution regular --frequency yr --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized-nofire/nofire-COU --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars_yr.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml

### For overshoots run both monthly and yearly
# overshoot hist
python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-hist/mon_files --resolution regular --frequency mon --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized-overshoot/overshoot-hist --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml w

python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-hist/yr_files --resolution regular --frequency yr --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized-overshoot/overshoot-hist --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars_yr.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml 

# overshoot ctrl
python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-ctrl/mon_files --resolution regular --frequency mon --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized-overshoot/overshoot-CTRL --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml

python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-ctrl/yr_files --resolution regular --frequency yr --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized-overshoot/overshoot-CTRL --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars_yr.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml 

# l
python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-l/mon_files --resolution regular --frequency mon --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized-overshoot/overshoot-l --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml

python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-l/yr_files --resolution regular --frequency yr --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized-overshoot/overshoot-l --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars_yr.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml 

# m
python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-m/mon_files --resolution regular --frequency mon --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized-overshoot/overshoot-m --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml 

python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-m/yr_files --resolution regular --frequency yr --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized-overshoot/overshoot-m --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars_yr.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml 

# ml
python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-ml/mon_files --resolution regular --frequency mon --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized-overshoot/overshoot-ml --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml

python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-ml/yr_files --resolution regular --frequency yr --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized-overshoot/overshoot-ml --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars_yr.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml 

# ml-cf
python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-ml-cf/mon_files --resolution regular --frequency mon --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized-overshoot/overshoot-ml-cf --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml

python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-ml-cf/yr_files --resolution regular --frequency yr --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized-overshoot/overshoot-ml-cf --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars_yr.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml 

# hl
python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-hl/mon_files --resolution regular --frequency mon --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized-overshoot/overshoot-hl --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml

python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-hl/yr_files --resolution regular --frequency yr --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized-overshoot/overshoot-hl --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars_yr.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml 

# hl-cf
python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-hl-cf/mon_files --resolution regular --frequency mon --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized-overshoot/overshoot-hl-cf --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml

python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-hl-cf/yr_files --resolution regular --frequency yr --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized-overshoot/overshoot-hl-cf --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars_yr.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml 

# vl
python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-vl/mon_files --resolution regular --frequency mon --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized-overshoot/overshoot-vl --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml

python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-vl/yr_files --resolution regular --frequency yr --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized-overshoot/overshoot-vl --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars_yr.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml 

# vl-cf
python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-vl-cf/mon_files --resolution regular --frequency mon --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized-overshoot/overshoot-vl-cf --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml

python scripts/cmor_driver.py --realm land --tsdir /nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-vl-cf/yr_files --resolution regular --frequency yr --outdir /nird/datalake/NS9560K/jessica/WIEMIP/cmorized-overshoot/overshoot-vl-cf --experiment piControl --model noresm --custom-yaml /nird/datalake/NS9560K/jessica/cmip7-prep/data/vrvars_yr.yaml --tables-root /nird/datalake/NS9560K/jessica/cmip7-cmor-tables --run-all-from-yaml 

