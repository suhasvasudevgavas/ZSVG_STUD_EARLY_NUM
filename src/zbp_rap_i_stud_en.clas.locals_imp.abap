CLASS lhc_stud DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR stud RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR stud RESULT result.
    METHODS earlynumbering_create FOR NUMBERING
      IMPORTING entities FOR CREATE stud.

ENDCLASS.

CLASS lhc_stud IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD earlynumbering_create.
    TRY.
        mapped-stud = VALUE #( FOR ls_entity IN entities
                               ( %cid = ls_entity-%cid id = cl_uuid_factory=>create_system_uuid( )->create_uuid_x16( ) ) ).
      CATCH cx_uuid_error.
        " handle exception
    ENDTRY.
  ENDMETHOD.

ENDCLASS.
