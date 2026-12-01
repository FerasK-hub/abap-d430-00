@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Abbildung 140'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity z00_c_travel_140
  as select from /dmo/travel
{
  key travel_id                             as TravelId,
      
      
      agency_id                             as AgencyId,
      customer_id                           as CustomerId,
      
      
      begin_date                            as BeginDate,
      end_date                              as EndDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      total_price                           as TotalPrice,
      currency_code                         as CurrencyCode,
      @Semantics.amount.currencyCode: 'currency_target'
      currency_conversion( amount => total_price,
                           source_currency => currency_code,
                           target_currency => cast( 'EUR' as  abap.cuky ) ,
                           exchange_rate_date => cast( '20260408' as abap.dats ),
                           error_Handling => 'KEEP_UNCONVERTED'  --'SET_TO_NULL'
                               )            as TotalPriceEUR,
      cast( 'EUR' as abap.cuky )            as currency_target,
      
      
      description                           as Description,
      status                                as Status,

      @Semantics.amount.currencyCode: 'currency_target'
      currency_conversion(
                     amount => total_price,
            source_currency => currency_code,
            target_currency => cast( 'EUR' as abap.cuky  ),
         exchange_rate_date => begin_date,
         
         error_handling => 'SET_TO_NULL'  ) as Demo_01





}
