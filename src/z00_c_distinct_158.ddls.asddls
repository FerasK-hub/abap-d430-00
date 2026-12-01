@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Demo Abbildung 158'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z00_C_DISTINCT_158 as select distinct from /dmo/flight
{
    key carrier_id as CarrierId,
    key connection_id as ConnectionId
}
