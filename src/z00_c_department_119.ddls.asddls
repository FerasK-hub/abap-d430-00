@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Demo Abbildung 119'
@Metadata.ignorePropagatedAnnotations: true
define view entity z00_c_department_119 as select from /LRN/R_Department_Rel
{
    key Id,
    Description,
    HeadId,
    AssistantId,
    max( _Employee.BirthDate) as BirthDateYoungest 
}
   group by
    Id ,
    Description,
    HeadId,
    AssistantId
