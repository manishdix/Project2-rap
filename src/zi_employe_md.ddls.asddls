@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'zi_employee_md'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zi_employe_md
  as select from zemployee_md
{
  key employee_id          as EmployeeId,
      employee_name        as EmployeeName,
      birth_date           as BirthDate,
      college              as College,
      father_name          as FatherName,
      mother_name          as MotherName,
      @Semantics.systemDateTime.lastChangedAt: true
      @Consumption.hidden: true
      last_change_at       as LastChangeAt,
      @Consumption.hidden: true
      @Semantics.user.lastChangedBy: true
      last_change_by       as LastChangeBy,
      @Consumption.hidden: true
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_change_at as LocalLastChangeAt,
      @Consumption.hidden: true
      @Semantics.user.createdBy: true
      created_by           as CreateBy
}
