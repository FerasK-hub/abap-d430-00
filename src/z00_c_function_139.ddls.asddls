@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Demo Abbildung 139'
@Metadata.ignorePropagatedAnnotations: true
define view entity z00_c_function_139 as select from /dmo/travel
{
    
    dats_is_valid( begin_date  ) as Valid,
    dats_add_days( begin_date, 7, 'FAIL' ) as add_7_days,
    dats_days_between( begin_date, end_date ) as duration,
    substring( begin_date, 5, 2 ) as extract_month,
    substring( begin_date, 1, 4 ) as extract_year
    
    
}
