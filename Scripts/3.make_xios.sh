#!/bin/bash
# Download and compile the selected XIOS on Cirrus. Run from Scripts/.
# Supports XIOS 2.5 and 3; compared Jan-Feb 1993 ocean-field values matched exactly.
set -e
source ./1.make_path.sh

module load PrgEnv-gnu
module load cray-hdf5-parallel
module load cray-netcdf-hdf5parallel

# Download XIOS 2.5 or copy the shared XIOS3 source.
case "$XIOS_VERSION" in
    2.5)
        git clone --branch xios-2.5.x --single-branch \
            https://gitlab.in2p3.fr/ipsl/projets/xios-projects/xios.git "$XIOS_DIR"
        ;;
    3)
        cp -rL /epccfs/n01/shared/xios3/. "$XIOS_DIR/"
        ;;
esac

# Copy the GNU architecture files: C++98 for 2.5, C++11 for 3.
cp "$gituhb_download/CS1.5_NEMO_support/XIOS_arch/xios-$XIOS_VERSION/"arch-X86_CIRRUS-Gnu.* "$XIOS_DIR/arch/"

cd "$XIOS_DIR"
./make_xios --prod --arch X86_CIRRUS-Gnu --netcdf_lib netcdf4_par --job 16 --full

echo "Executable is $XIOS_DIR/bin/xios_server.exe"
cd "$WDIR"
