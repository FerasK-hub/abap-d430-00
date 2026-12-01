@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Übung 16 Datensets in CDS-Views'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z00_C_DepartmentQuery
  with parameters
    p_target_curr : /dmo/currency_code,
    p_date        : abap.dats
  as select from     Z00_C_EMPLOYEEQUERYP(
                     p_target_curr: $parameters.p_target_curr  ,
                     p_date:  $parameters.p_date ) as e
    right outer join Z00_R_DEPARTMENT              as d on e.DepartmentId = d.Id
    --left outer join Z00_R_DEPARTMENT              as d on e.DepartmentId = d.Id
    --inner join Z00_R_DEPARTMENT              as d on e.DepartmentId = d.Id
{

  d.Id,
  d.Description,
  avg( e.CompanyAffiliation as abap.dec(11,1) ) as AvarageAffiliation,
  @Semantics.amount.currencyCode: 'CurrencyCodeTarget'
  sum( e.AnnualSalaryConverted )                as TotalSalary,
  e.CurrencyCodeTarget
}
group by
  d.Id,
  d.Description,
  e.CurrencyCodeTarget
