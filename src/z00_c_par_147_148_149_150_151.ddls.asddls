@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Demo Abbildung 147,148,149,150,151'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z00_C_PAR_147_148_149_150_151
  with parameters
    @EndUserText.label: 'Target Currency'
    Target_Currency : /dmo/currency_code, //Abb.147 Abb.149
    FreeOrOccupied  : abap.char( 1 ),     //Abb.148
    @Environment.systemField: #SYSTEM_LANGUAGE
    language        : spras,              //Abb.150
    @Environment.systemField: #SYSTEM_DATE
    FirstFlightDate : /dmo/flight_date //Abb.151
  as select from /DMO/I_Flight
{
  key AirlineID,
  key ConnectionID,
  key FlightDate,

      $parameters.Target_Currency                                           as TargetCurrency, //Abb.147

      case $parameters.FreeOrOccupied                                                          //Abb.148
         when 'X'  then MaximumSeats - OccupiedSeats
        else 0
        end                                                                 as SeatsFree,

      //**********************************************************************

      case CurrencyCode
            when 'SGD' then 'EUR'
            when 'JPY' then 'EUR'
          else CurrencyCode
        end                                                                 as CurrencyCodeReplaceOld,

      cast(  $projection.CurrencyCodeReplaceOld as   /dmo/currency_code   ) as CurrencyCodeReplace,


      //***********************************************************************



      @Semantics.amount.currencyCode: 'TargetCurrency' //Abb.149
      currency_conversion( amount => Price,
                  source_currency => $projection.CurrencyCodeReplace,
                  target_currency => $parameters.Target_Currency,
               exchange_rate_date => $session.user_date,
               error_handling => 'SET_TO_NULL'
                )                   as PriceConverted,



      _Currency._Text[ 1: Language = $parameters.language   ].CurrencyName  as CurrencyNameText,  //Abb.150
      _Currency._Text[ 1: Language = 'E'   ].CurrencyName                   as CurrencyNameEN,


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


where
  /DMO/I_Flight.FlightDate > $parameters.FirstFlightDate   //Abb.151
