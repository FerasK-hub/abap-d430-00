@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Customer'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z00_R_CUSTOMER1
  as select from z00customer
  association [0..*] to Z00_R_ORDER1 as _Orders on $projection.Customerid = _Orders.Customerid

{
  key customerid      as Customerid,
      first_name      as FirstName,
      last_name       as LastName,
      city            as City,
      street          as Street,
      postcode        as Postcode,
//      _Orders.Orderid as OrderID,
//      _Orders.Amount  as Amount,
      _Orders
      
      

}
