#!/usr/bin/env python3
""" 
Utility functions for processing multi-plexed FATES dimensions prior to cmorization

Usage:
    python deduplex_fates_dims.py --inputdir <inputdir> --outputdir <outputdir> --varlist <varlist> 
"""

import numpy as np
import xarray as xr

import argparse
import os
from pathlib import Path

def lulu_to_lu_by_lu(lulu_var, dataset):
    return deduplex(dataset, lulu_var, "landuse", "landuse")

def deduplex(dataset, this_var, dim1_short, dim2_short):
    
    # Get DataArray
    if isinstance(this_var, xr.DataArray):
        da_in = this_var
    elif isinstance(this_var, str):
        da_in = dataset[this_var]
    else:
        raise TypeError("this_var must be either string or DataArray, not " + type(this_var))

    # Get combined dim name
    dim_combined = _get_dim_combined(dim1_short, dim2_short)
    if dim_combined not in da_in.dims:
        raise NameError(f"Dimension {dim_combined} not present in DataArray with dims {da_in.dims}")

    # Get individual dim names
    dim1 = _get_check_dim(dim1_short, dataset)
    dim2 = _get_check_dim(dim2_short, dataset)

    dim1_short_name = "LUT_in"
    dim2_short_name = "LUT_out"

    # Split multiplexed dimension into its components
    n_dim1 = len(dataset[dim1])
    da_out = (
        da_in.rolling({dim_combined: n_dim1}, center=False)
        .construct(dim1)
        .isel({dim_combined: slice(n_dim1 - 1, None, n_dim1)})
        .rename({dim_combined: dim2_short_name})
        .assign_coords({dim1: dataset[dim1]})
        .assign_coords({dim2: dataset[dim2]})
    )
    da_out = da_out.rename({dim1: dim1_short_name})


    da_dim1 = da_out.sum(dim=dim2_short_name)
    da_dim2 = da_out.sum(dim=dim1_short_name)

    
    # get the first part of the var name before the duplexed dimension and append the new dim names   
    new_var_name1 = this_var.rsplit("_", 1)[0] + "_" + dim1_short_name
    new_var_name2 = this_var.rsplit("_", 1)[0] + "_" + dim2_short_name

    dataset[new_var_name1] = da_dim1
    dataset[new_var_name2] = da_dim2

    return dataset

def _get_dim_combined(dim1_short, dim2_short):
    dim_combined = "fates_lev" + dim1_short + dim2_short
    # Handle further-shortened dim names
    if dim_combined == "fates_levlanduselanduse":
        dim_combined = "fates_levlulu"             
    return dim_combined

def _get_check_dim(dim_short, dataset):
    dim = "fates_lev" + dim_short
    if dim not in dataset.dims:
        raise NameError(f"Dimension {dim} not present in Dataset with dims {dataset.dims}")
    return dim


def parse_arguments():
    parser = argparse.ArgumentParser(
        description="Utility functions for processing multi-plexed FATES dimensions prior to cmorization"
    )
    parser.add_argument(
        "--inputdir",
        type=str,
        required=True,
        help="Directory containing input files",
    )
    parser.add_argument(
        "--outputdir",
        type=str,
        required=True,
        help="Directory to write output files",
    )
    parser.add_argument(
        "--varlist",
        type=str,
        required=True,
        help="Comma-separated list of variables to process",
    )
    args = parser.parse_args()
    return args


def main():
    args = parse_arguments()
    inputdir = Path(args.inputdir)
    outputdir = Path(args.outputdir)
    varlist = [var.strip() for var in args.varlist.split(",")]

    print(inputdir)
    
    # Ensure output directory exists
    os.makedirs(outputdir, exist_ok=True)
    
    # Process each file in the input directory
    for file_path in inputdir.glob("*.nc"):
        dataset = xr.open_dataset(file_path)
    
        # Process each variable in the varlist
        for var in varlist:
            if var in dataset:
                
                if var.endswith("LULU"):
                    print('deduplexing', var)
                    deduplexed_dataset = lulu_to_lu_by_lu(var, dataset)   
               
        # Save the modified dataset to the output directory
        output_file_path = outputdir / file_path.name
        deduplexed_dataset.to_netcdf(output_file_path)
        print(f"Processed {file_path} and saved to {output_file_path}")

if __name__ == "__main__":
    main()
