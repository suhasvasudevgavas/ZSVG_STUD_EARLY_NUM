@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'Projection cds entity for student'

@Metadata.ignorePropagatedAnnotations: true

@Metadata.allowExtensions: true

define root view entity zrap_c_stud_en
  provider contract transactional_query
  as projection on zrap_i_stud_en

{
  key Id,

      Fname,
      Lname,
      Dob,
      Class,
      CreatedBy,
      CreatedAt,
      LastchangedBy,
      LastchangedAt,
      LocinstLastchangedAt
}
