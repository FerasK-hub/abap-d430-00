@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Demo Abbildung 153'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z00_C_PARAMETERS_USE_PAR
  with parameters
    @EndUserText.label: 'Sprache'      -- 4
    Language        : spras,
    @EndUserText.label: 'Flugdatum'
    FirstFlightDate : /dmo/flight_date -- 5


  as select from z00_c_parameters(
                 TargetCurrency: 'EUR',
                 FreeOrOccupied: 'X',
                 Language: $parameters.Language,
                 FirstFlightDate:  $parameters.FirstFlightDate )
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
