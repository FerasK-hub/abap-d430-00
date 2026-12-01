@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Demo Abbildung 153'
@Metadata.ignorePropagatedAnnotations: true
define view entity z00_c_par_parent_153 
with parameters Language : spras,
                FirstFlightDate : /dmo/flight_date

as select from Z00_C_PAR_147_148_149_150_151
( Target_Currency: 'EUR', 
  FreeOrOccupied: 'X', 
  language: $parameters.Language, 
  FirstFlightDate: $parameters.FirstFlightDate )
{
   key AirlineID,
   key ConnectionID,
   key FlightDate,
   TargetCurrency,
   SeatsFree,
   CurrencyCodeReplaceOld,
   CurrencyCodeReplace,
   @Semantics.amount.currencyCode: 'CurrencyCode'
   PriceConverted,
   CurrencyNameText,
   CurrencyNameEN,
   @Semantics.amount.currencyCode: 'CurrencyCode'
   Price,
   CurrencyCode,
   PlaneType,
   MaximumSeats,
   OccupiedSeats,
   /* Associations */
   _Airline,
   _Connection,
   _Currency 
}
