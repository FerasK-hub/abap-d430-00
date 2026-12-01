@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Demo'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z00_C_DEPARTMENT_Demo as select from Z00_R_DEPARTMENT
{
    key Id,
    Description,
    HeadId,
    AssistantId,
    CreatedBy,
    CreatedAt,
    LocalLastChangedBy,
    LocalLastChangedAt,
    LastChangedAt,
    /* Associations */
    _Assistant,
    _Employee,
    _Head.LastName as HeadLastName,
    _Assistant.LastName as AssistLastName
}
