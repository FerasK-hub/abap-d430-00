@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Bestellungen'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z00_R_ORDER1 as select from z00order
association [1..1] to Z00_R_CUSTOMER1 as _customer 
    on $projection.Customerid = _customer.Customerid
     


{
    key orderid as Orderid,
    /* start suppress warning shlporigin_not_inherited */
    customerid as Customerid,
    /* end suppress warning shlporigin_not_inherited */
    amount as Amount,
    _customer,
    _customer.LastName as LastName,
    _customer.Postcode as PostCode
    
}
   where _customer.Postcode = '80939' 
