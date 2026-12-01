@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@EndUserText: {
  label: '###GENERATED Core Data Service Entity'
}
@ObjectModel: {
  sapObjectNodeType.name: 'Z00EMPLOY'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_00EMPLOY
  provider contract transactional_query
  as projection on ZR_00EMPLOY
  association [1..1] to ZR_00EMPLOY as _BaseEntity on $projection.EmployeeID = _BaseEntity.EmployeeID
{
  key EmployeeID,
  @EndUserText.label: 'FirstName ZC_00Employ'
  FirstName,
  LastName,
  BirthDate,
  EntryDate,
  DepartmentID,
  @Semantics: {
    amount.currencyCode: 'CurrencyCode'
  }
  AnnualSalary,
  @Consumption: {
    valueHelpDefinition: [ {
      entity.element: 'Currency', 
      entity.name: 'I_CurrencyStdVH', 
      useForValidation: true
    } ]
  }
  CurrencyCode,
  @Semantics: {
    user.createdBy: true
  }
  CreatedBy,
  @Semantics: {
    systemDateTime.createdAt: true
  }
  CreatedAt,
  @Semantics: {
    user.localInstanceLastChangedBy: true
  }
  LocalLastChangedBy,
  @Semantics: {
    systemDateTime.localInstanceLastChangedAt: true
  }
  LocalLastChangedAt,
  @Semantics: {
    systemDateTime.lastChangedAt: true
  }
  LastChangedAt,
  _BaseEntity
}
