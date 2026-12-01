@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Demo Abbildung 153'
@Metadata.ignorePropagatedAnnotations: true
define view entity z00_c_parameters_use as 
   select from z00_c_parameters( 
            TargetCurrency: 'EUR', 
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
