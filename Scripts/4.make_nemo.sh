#!/bin/bash
# Download and compile NEMO using the selected XIOS. Run from Scripts/.
set -e
source ./1.make_path.sh
REV=13653

# Use the same GNU modules as the XIOS build.
module load PrgEnv-gnu
module load cray-hdf5-parallel
module load cray-netcdf-hdf5parallel
module load subversion/1.14.2

# Download NEMO 4.0.4.
svn checkout -r$REV https://svn-mirror.nemo-ocean.eu/NEMO/releases/r4.0/r4.0.4 "$NEMO"
cd "$NEMO"

# Copy the architecture file and set the selected XIOS path.
cp "$gituhb_download/CS1.5_NEMO_support/NEMO_arch/arch-$HPC_TARG.fcm" arch/
sed -i "s|XXX_XIOS_DIR_XXX|$XIOS_DIR|g" "arch/arch-$HPC_TARG.fcm"

# Register the configuration and copy its source changes and CPP keys.
mkdir -p "$CONFIG_DIR/MY_SRC"
echo "$CONFIG OCE" >> "$CDIR/work_cfgs.txt"
cp "$gituhb_download/MY_SRC/"* "$CONFIG_DIR/MY_SRC/"
cp "$gituhb_download/CS1.5_NEMO_support/cpp_co9-amm7.fcm" "$CONFIG_DIR/cpp_$CONFIG.fcm"

# Compile NEMO.
./makenemo -m "$HPC_TARG" -r "$CONFIG" -j 16

echo "Executable is $CONFIG_DIR/BLD/bin/nemo.exe"
cd "$WDIR"
