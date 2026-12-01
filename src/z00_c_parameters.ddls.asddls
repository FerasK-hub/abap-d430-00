@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Demo Abbildung 147'
@Metadata.ignorePropagatedAnnotations: true
define view entity z00_c_parameters
  with parameters
//    @EndUserText.label: 'Zielwährung'
//    @Consumption: {
//    valueHelpDefinition: [ {
//      entity.element: 'Currency', 
//      entity.name: 'I_CurrencyStdVH', 
//      useForValidation: true
//    } ]
//  }
    TargetCurrency  : /dmo/currency_code, -- 1,3
    @EndUserText.label: 'Freie Plätze oder belegte Plätze'
    FreeOrOccupied  : abap.char(1),       -- 2
    @EndUserText.label: 'Sprache'         -- 4
    @Environment.systemField: #SYSTEM_LANGUAGE
    Language        : spras,
    @EndUserText.label: 'Flugdatum'
    @Environment.systemField: #SYSTEM_DATE
    FirstFlightDate : /dmo/flight_date    -- 5
  as select from /DMO/I_Flight
{
  key AirlineID,
  key ConnectionID,
  key FlightDate,
      OccupiedSeats,
      MaximumSeats,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      Price,
      CurrencyCode,

      case $parameters.FreeOrOccupied                                                          -- 2
            when 'X'  then MaximumSeats - OccupiedSeats
            else OccupiedSeats
      end                                                                  as Seats,
      $parameters.TargetCurrency                                           as Target_Currency, -- 1
      @Semantics.amount.currencyCode: 'Target_Currency'
      -- currency_conversion( amount => amount, 
      --             source_currency => source_currency, 
      --             target_currency => target_currency, 
      --          exchange_rate_date => exchange_rate_date )
      currency_conversion( amount => Price,                                                    -- 3
                  source_currency => CurrencyCode,
      -- target_currency => $projection.Target_Currency,
                  target_currency => $parameters.TargetCurrency,
               exchange_rate_date => $session.user_date,
                 error_handling   => 'SET_TO_NULL'
               )                                                           as PriceConverted,


      $session.system_language                                             as CurrencyNameSystemDemo,

      _Currency._Text[ Language = $session.system_language  ].CurrencyName as CurrencyNameSystem, --4
      _Currency._Text[ Language = $parameters.Language  ].CurrencyName     as CurrencyNameInput   --4

      //    Price,
      //    CurrencyCode,
      //    PlaneType,
      //    MaximumSeats,
      //    OccupiedSeats,
      //    /* Associations */
      //    _Airline,
      //    _Connection,
      //    _Currency
}

where
  /DMO/I_Flight.FlightDate > $parameters.FirstFlightDate      -- 5
