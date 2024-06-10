import cdsapi

c = cdsapi.Client()

c.retrieve(
    'reanalysis-era5-single-levels',
    {
        'product_type': 'reanalysis',
        'variable': [ 'snow_albedo',
            'snow_depth', 'snowfall','mean_sea_level_pressure', 'skin_temperature',
            'high_cloud_cover', 'low_cloud_cover', 'medium_cloud_cover',
            'total_cloud_cover',
            '10m_u_component_of_wind', '10m_v_component_of_wind', '2m_dewpoint_temperature',
            '2m_temperature', 'convective_precipitation', 'large_scale_precipitation',
            'surface_latent_heat_flux', 'surface_net_solar_radiation', 'surface_net_thermal_radiation',
            'surface_pressure', 'surface_sensible_heat_flux', 'total_precipitation','top_net_solar_radiation', 'top_net_thermal_radiation',
        ],
        'year': '2016',
        'month': [
            '11','12',
            #'04', '05', '06',
            #'07', '08', 
            #'09',
            #'10', '11', '12',
        ],
        'day': [
            '01', '02', '03',
            '04', '05', '06',
            '07', '08', '09',
            '10', '11', '12',
            '13', '14', '15',
            '16', '17', '18',
            '19', '20', '21',
            '22', '23', '24',
            '25', '26', '27',
            '28', '29', '30',
            '31',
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
    'ERA5_hourly_surf_.25deg_2016.NovDec.nc')
