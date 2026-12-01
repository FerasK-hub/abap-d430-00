CLASS zcl_d430_00_13parameters DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_d430_00_13parameters IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    " Variante 1
    SELECT FROM z00_c_parameters_use_par( language = 'D'  , firstflightdate = '20270101' )
       FIELDS * INTO TABLE @DATA(lt_result1).

    out->write( lt_result1 ).

    out->write( '------------------------------------------------------------' ).

    " Variante 2
    DATA(today) = cl_abap_context_info=>get_system_date( ).
    TRY.
        DATA(language) = cl_abap_context_info=>get_user_language_abap_format( ).
      CATCH cx_root.
    ENDTRY.



    SELECT FROM z00_c_parameters_use_par( language = @( language )  , firstflightdate = @( today ) )
       FIELDS * INTO TABLE @DATA(lt_result2).

    out->write( lt_result2 ).

    " Variante 3
    out->write( '------------------------------------------------------------' ).

    TRY.
        SELECT FROM z00_c_parameters_use_par(
         language = @( cl_abap_context_info=>get_user_language_abap_format( ) )  ,
         firstflightdate = @( cl_abap_context_info=>get_system_date( ) ) )
      FIELDS * INTO TABLE @DATA(lt_result3).

        out->write( lt_result3 ).

      CATCH cx_root.
    ENDTRY.

**********************************************************************************************
    DATA lv_user TYPE cl_abap_context_info=>ty_user_name.
    lv_user = 'CB9980000012'.

    TRY.
        DATA(language1) = cl_abap_context_info=>get_user_language_abap_format(
                            iv_buser = lv_user ).
      CATCH cx_abap_context_info_error  INTO DATA(lx_CX_ABAP_CONTEXT_INFO_ERROR) .
        out->write( lx_cx_abap_context_info_error->get_text(  )  ).

    ENDTRY.
    out->write( language1 ).

  ENDMETHOD.
ENDCLASS.
