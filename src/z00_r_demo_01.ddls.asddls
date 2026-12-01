@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Demo'
@Metadata.ignorePropagatedAnnotations: true
/*+[hideWarning] { "IDS" : [ "KEY_CHECK" ] }*/
define view entity Z00_R_Demo_01 as select from /dmo/connection
{
   carrier_id as CarrierId,
   connection_id as ConnectionId,
   airport_from_id as AirportFromId,
   airport_to_id as AirportToId
//   departure_time as DepartureTime,  Buhl
//   arrival_time as ArrivalTime,
//   distance as Distance,
//   distance_unit as DistanceUnit 
}
