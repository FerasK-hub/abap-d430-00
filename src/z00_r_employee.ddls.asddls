//@AbapCatalog.viewEnhancementCategory: [#NONE]
//@AbapCatalog.dataMaintenance: #RESTRICTED

@AbapCatalog: {
                viewEnhancementCategory: [ #PROJECTION_LIST ],
                extensibility.dataSources: [ 'Employee' ],
                extensibility.elementSuffix: 'ZEM',
                dataMaintenance: #RESTRICTED
              }


@ObjectModel.usageType: {
           serviceQuality: #D,
           sizeCategory: #M,
           dataClass: #MASTER
 }
 





@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Übung 07,08 Basis CDS'
@Metadata.ignorePropagatedAnnotations: true



define view entity Z00_R_Employee
  as select from z00employ as Employee
    association [1..1] to Z00_R_DEPARTMENT as _Department
     on $projection.DepartmentId = _Department.Id  
{
  key employee_id           as EmployeeId,
      first_name            as FirstName,
      @EndUserText.label: 'Name'
      @EndUserText.quickInfo: 'Name Quick'
      last_name             as LastName, 
      birth_date            as BirthDate,
      @EndUserText.label: 'Eintrittsdatum'
      entry_date            as EntryDate,
      /* start suppress warning shlporigin_not_inherited */
      department_id         as DepartmentId,
      /* end suppress warning shlporigin_not_inherited */
      @Semantics.amount.currencyCode: 'CurrencyCode'
      @EndUserText.label: 'AnnualSalary Übung 08'
      annual_salary         as AnnualSalary,
      @EndUserText.label: 'Currency übung 08'
      currency_code         as CurrencyCode,
      created_by            as CreatedBy,
      created_at            as CreatedAt,
      local_last_changed_by as LocalLastChangedBy,
      local_last_changed_at as LocalLastChangedAt,
      last_changed_at       as LastChangedAt,
      _Department
      
}
