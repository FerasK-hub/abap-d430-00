@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Demo Abbildung 153'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z00_C_PARAMETERS_USE_USD as 
   select from z00_c_parameters( 
            TargetCurrency: 'USD', 
            FreeOrOccupied: 'X', 
            Language: 'D', 
            FirstFlightDate:   '20270101' )
{
    key AirlineID,
    key ConnectionID,
    key FlightDate,
    OccupiedSeats,
    MaximumSeats,
    @Semantics.amount.currencyCode: 'CurrencyCode'
    Price,
    CurrencyCode,
    Seats,
    Target_Currency,
    @Semantics.amount.currencyCode: 'CurrencyCode'
    PriceConverted,
    CurrencyNameSystemDemo,
    CurrencyNameSystem,
    CurrencyNameInput
}
