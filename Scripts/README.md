# First-time build on Cirrus

Edit `1.make_path.sh` to set the repository, working and forcing directories.
Choose the XIOS version there:

```bash
export XIOS_VERSION=3       # or 2.5
```

Use a new working directory (`WDIR`) for a fresh installation, then run these
commands from `Scripts/`:

```bash
bash 2.make_directories.sh
bash 3.make_xios.sh
bash 4.make_nemo.sh
bash 5.make_tools.sh          # when the NEMO tools are needed
bash 6.make_test_run.sh
```

Step 3 downloads XIOS 2.5 from the GitLab `xios-2.5.x` branch, or copies XIOS3
from `/epccfs/n01/shared/xios3`, then compiles with GNU. The version-specific
architecture files use C++98 for XIOS 2.5 and C++11 for XIOS3.

Step 4 downloads NEMO 4.0.4, copies the architecture file and local source
changes, sets `%XIOS_HOME` to the selected XIOS directory, and compiles NEMO.
Step 6 links the resulting NEMO executable and the selected XIOS server into
the run directory. Keep the same XIOS selection throughout these steps.

These scripts perform the initial setup; they do not manage rebuilds or backups.
Review `runnemo.slurm`, then submit it from the prepared run directory.
