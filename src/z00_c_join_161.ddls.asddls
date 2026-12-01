@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Demo Abbildung 161'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z00_C_JOIN_161
  as select from /dmo/carrier as a
    inner join   /dmo/connection as b on a.carrier_id = b.carrier_id
  association [0..*] to /dmo/flight as _flights 
      on  $projection.CarrierId    = _flights.carrier_id and
          $projection.ConnectionId = _flights.connection_id
                                                     
                                                
{
  key a.carrier_id       as CarrierId,
      a.name             as Name,
      a.currency_code    as CurrencyCode,
      b.connection_id    as ConnectionId,
      b.airport_from_id,
      b.airport_to_id,
      _flights

}
