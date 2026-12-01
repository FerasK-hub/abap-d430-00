CLASS zcl_d430_00_01diverse_themen DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_d430_00_01diverse_themen IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.



    DATA lt_demo_01 TYPE TABLE OF z00_c_cast_129.
    SELECT FROM z00_c_cast_129 FIELDS * INTO TABLE @lt_demo_01.

   out->write( lt_demo_01 ).

    return.
*******************************************************************
**Abb. 128 ABAP SQL
*
*    SELECT FROM z00_c_cast_128 FIELDS * INTO TABLE @DATA(lt_result_1).
*    out->write( lt_result_1 ).
*
*
*
*
*
*    SELECT FROM /dmo/carrier FIELDS
*          'DEMO' AS Demo_1,
*           1 AS Demo_2,
*          -1 AS Demo_3,
*           carrier_id,
*           `Demo_1` AS Demo_4,
*           '1234' AS Demo_5,
*           CAST( '123.45' AS DEC( 7,2 )  ) AS Demo_6
*           INTO TABLE @DATA(lt_result3).
*
*    out->write( lt_result3 ).
*
*    RETURN.

***************************************************

*    AUTHORITY-CHECK
*            OBJECT '/LRN/CARR'
*                 ID '/LRN/CARR' FIELD i_carrier_id
*                 ID 'ACTVT'    FIELD '03'.
*
    SELECT FROM z00_c_flight FIELDS * INTO TABLE @DATA(lt_result).

    out->write( lt_result  ).

*****************************************************
    DATA ls_demo_01 TYPE z00_r_customer1.
    ls_demo_01-Customerid = '000001'.

    DATA ls_demo_02 TYPE z00_r_order1.
    ls_demo_02-LastName = 'Maier'.


******************************************************
    DATA lt_collection1 TYPE z00_t_demo_03.
    DATA lo_collection1 LIKE LINE OF lt_collection1.

    LOOP AT lt_collection1 INTO lo_collection1.

    ENDLOOP.


******************************************************
    DATA lv_demo_v TYPE zcl_00_types=>ty_v_demo_01.
    DATA lv_demo_s TYPE zcl_00_types=>ty_s_demo_01.
    DATA lv_demo_t TYPE zcl_00_types=>ty_t_demo_01.

    DATA lv_demo_v_string LIKE zcl_00_types=>gv_demo_01.
    DATA lv_demo_v_string_c LIKE zcl_00_types=>gc_demo_01.


    DATA lo_demo TYPE REF TO zcl_00_types.
    DATA lv_demo_v_string_mv LIKE lo_demo->mv_demo_01.

*******************************************************
    DATA lv_demo_01B TYPE z00_department_id.
*******************************************************
    DATA lv_demo_01A TYPE z00_department_id_a.

***************************************************************
    DATA lv_demo_01 TYPE p LENGTH 3 DECIMALS 2.  "-999.99 999,99
    lv_demo_01 = '999.99-'.
    out->write( lv_demo_01  ).
***************************************************************
    DATA lv_demo_02 TYPE /dmo/flight_price.
    lv_demo_02 = '123456789012345.01'.
    out->write( lv_demo_02  ).
***************************************************************
    DATA lo_demo_01 TYPE z00_dat_ref01.
    DATA lt_collection TYPE TABLE OF z00_dat_ref01.

    lo_demo_01 = NEW #(  ).
    APPEND lo_demo_01 TO lt_collection.

    lo_demo_01 = NEW #(  ).
    APPEND lo_demo_01 TO lt_collection.



  ENDMETHOD.
ENDCLASS.
