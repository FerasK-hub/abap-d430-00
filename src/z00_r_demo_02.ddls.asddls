@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Demo'
@Metadata.ignorePropagatedAnnotations: true

//@ObjectModel.usageType.dataClass: #MIXED

@ObjectModel: { usageType: {
    dataClass: #MIXED,
    serviceQuality: #X,
    sizeCategory: #S
               } }
define view entity Z00_R_Demo_02
  as select from /dmo/connection
{

  key carrier_id      as          CarrierId,
  key connection_id   as          ConnectionId,
      airport_from_id as          AirportFromId,
      airport_to_id   /*demo*/ as AirportToId,
      departure_time  as          DepartureTime,
      arrival_time    as          ArrivalTime,
      distance        as          Distance,
      distance_unit   as          DistanceUnit


}
