#!/bin/bash

#python scripts/gen_timeseries.py --inputdir=/nird/datalake/NS9560K/jessica/raw_WIEMIP_v2/noresm-fates-f09-wiemip-overshoot-l_v2.2026-10-22/lnd/hist --realm=land --outputdir=/nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-l --model noresm --frequency mon --varlist SOILLIQ

python scripts/gen_timeseries.py --inputdir=/nird/datalake/NS9560K/jessica/raw_WIEMIP_v2/noresm-fates-f09-wiemip-overshoot-m_v2.2026-09-14/lnd/hist --realm=land --outputdir=/nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-m --model noresm --frequency mon --varlist SOILLIQ

#python scripts/gen_timeseries.py --inputdir=/nird/datalake/NS9560K/jessica/raw_WIEMIP_v2/noresm-fates-f09-wiemip-overshoot-ml_v2.2026-09-14/lnd/hist --realm=land --outputdir=/nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-ml --model noresm --frequency mon --varlist SOILLIQ

python scripts/gen_timeseries.py --inputdir=/nird/datalake/NS9560K/jessica/raw_WIEMIP_v2/noresm-fates-f09-wiemip-overshoot-ml_cf_v2.2026-09-14/lnd/hist --realm=land --outputdir=/nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-ml-cf --model noresm --frequency mon --varlist SOILLIQ

#python scripts/gen_timeseries.py --inputdir=/nird/datalake/NS9560K/jessica/raw_WIEMIP_v2/noresm-fates-f09-wiemip-overshoot-hl_v2.2026-10-22/lnd/hist --realm=land --outputdir=/nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-hl --model noresm --frequency mon --varlist SOILLIQ

#python scripts/gen_timeseries.py --inputdir=/nird/datalake/NS9560K/jessica/raw_WIEMIP_v2/noresm-fates-f09-wiemip-overshoot-hl_cf_v2.2026-10-29/lnd/hist --realm=land --outputdir=/nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-hl-cf --model noresm --frequency mon --varlist SOILLIQ

#python scripts/gen_timeseries.py --inputdir=/nird/datalake/NS9560K/jessica/raw_WIEMIP_v2/noresm-fates-f09-wiemip-overshoot-vl_v2.2026-09-14/lnd/hist --realm=land --outputdir=/nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-vl --model noresm --frequency mon --varlist SOILLIQ

#python scripts/gen_timeseries.py --inputdir=/nird/datalake/NS9560K/jessica/raw_WIEMIP_v2/noresm-fates-f09-wiemip-overshoot-vl_cf_v2.2026-09-14/lnd/hist --realm=land --outputdir=/nird/datalake/NS9560K/jessica/WIEMIP/tseries/overshoot-vl-cf --model noresm --frequency mon --varlist SOILLIQ
