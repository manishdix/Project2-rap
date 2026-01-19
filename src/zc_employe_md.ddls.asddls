@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection view on zi_employe_md'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity zc_employe_md provider contract transactional_query as projection on zi_employe_md
{
    key EmployeeId,
    EmployeeName,
    BirthDate,
    College,
    FatherName,
    MotherName,
    LastChangeAt,
    LastChangeBy,
    LocalLastChangeAt,
    CreateBy
}
