"""
Set ERA5 user defined parameters
"""

y0 = 1993 # Initial year
y1 = 2025 # Final year

## Compute specific humidity or not
sph_ON = True

# Variable list
var_list = { 
       "10m_u_component_of_wind" : "u10",
       "10m_v_component_of_wind" : "v10",
       "2m_temperature"          : "t2m", 
       "mean_sea_level_pressure" : "msl", 
       "mean_snowfall_rate"      : "msr" ,
       "mean_surface_downward_long_wave_radiation_flux"  : "msdwlwrf",
       "mean_surface_downward_short_wave_radiation_flux" : "msdwswrf",
       "mean_total_precipitation_rate" : "mtpr" }

if sph_ON :
   var_list[ "surface_pressure"  ] = 'sp'
   var_list[ "2m_dewpoint_temperature" ] = 'd2m'

head = '/work/binguo/pySBC/CS1.5_hindcast_v1' # head path (set by user)
raw_path       = '/projectsa/NEMO/Forcing/'    # raw data
tmp_path       = head + 'Extract'  # temp extraction space
processed_path = head + 'Forcing'  # processed forcing

# set domain extent
east  =   2.  # east border
west  =  -12.  # west border
north =   55.  # north border
south =   45.  # south border
