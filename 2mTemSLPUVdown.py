import cdsapi

c = cdsapi.Client()

c.retrieve(
    'reanalysis-era5-single-levels',
    {
        'product_type': 'reanalysis',
        'variable': [ 'mean_sea_level_pressure', 
            '10m_u_component_of_wind', '10m_v_component_of_wind', 
            '2m_temperature',
        ],
        'year': '1980',
        'month': [
            '12',
            #'04', '05', '06',
            #'07', '08', 
            #'09',
            #'10', '11', '12',
        ],
        'day': [  
            '30',
        ],
        'time': [
            '00:00', '01:00', '02:00',
            '03:00', '04:00', '05:00',
            '06:00', '07:00', '08:00',
            '09:00', '10:00', '11:00',
            '12:00', '13:00', '14:00',
            '15:00', '16:00', '17:00',
            '18:00', '19:00', '20:00',
            '21:00', '22:00', '23:00',
        ],
        'area': [
            80, -180, 10,
            -90,
        ],
        'grid':[.25,.25],
        'format': 'netcdf',
    },
    'ERA5_hourly_surf_.25deg_1980_Dec_30.nc')
