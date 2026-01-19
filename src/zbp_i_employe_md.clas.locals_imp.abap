CLASS lhc_zi_employe_md DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_employe_md RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zi_employe_md RESULT result.
    METHODS validatebirth FOR VALIDATE ON SAVE
      IMPORTING keys FOR zi_employe_md~validatebirth.
    METHODS earlynumbering_create FOR NUMBERING
      IMPORTING entities FOR CREATE zi_employe_md.

ENDCLASS.

CLASS lhc_zi_employe_md IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD earlynumbering_create.

    DATA lv_next_id TYPE zemployee_md-employee_id.

    SELECT MAX( employee_id )
      FROM zemployee_md
      INTO @lv_next_id.

    IF lv_next_id IS INITIAL.
      lv_next_id = 0.
    ENDIF.

    TRY.
        LOOP AT entities INTO DATA(ls_entity).
          lv_next_id += 1.

          mapped-zi_employe_md = VALUE #(
            BASE mapped-zi_employe_md
            ( %cid       = ls_entity-%cid
              EmployeeId = lv_next_id
              %is_draft =  ls_entity-%is_draft )
          ).
        ENDLOOP.

      CATCH cx_abap_behv_save_failed INTO DATA(lx_save).
        LOOP AT entities INTO ls_entity.
          failed-zi_employe_md = VALUE #(
            BASE failed-zi_employe_md
            ( %cid = ls_entity-%cid )
          ).

          reported-zi_employe_md = VALUE #(
            BASE reported-zi_employe_md
            ( %cid    = ls_entity-%cid
              %create = if_abap_behv=>mk-on
              %msg    = new_message_with_text(
                          severity = if_abap_behv_message=>severity-error
                          text     = lx_save->get_longtext( ) ) )
          ).
        ENDLOOP.
    ENDTRY.

  ENDMETHOD.


  METHOD validateBirth.

    READ ENTITY IN LOCAL MODE zi_employe_md
    FIELDS ( EmployeeId BirthDate )
    WITH CORRESPONDING #( keys )
    RESULT DATA(wtl_data).

    CHECK wtl_data IS NOT INITIAL.

    LOOP AT wtl_data INTO DATA(wel_data).
      IF wel_data-BirthDate > '20150101'.
        failed-zi_employe_md = VALUE #(  BASE failed-zi_employe_md ( %tky = wel_data-%tky ) ).
        reported-zi_employe_md = VALUE #( BASE reported-zi_employe_md (  %tky = wel_data-%tky %msg = new_message_with_text(
                                                                                                       severity = if_abap_behv_message=>severity-error
                                                                                                       text     = 'Birth date should be less than 2015 year'
                                                                                                     ) ) ).
      ENDIF.
    ENDLOOP.

  ENDMETHOD.

ENDCLASS.
