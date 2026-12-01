CLASS zcl_d430_00_03range_table DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_d430_00_03range_table IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA lt_range TYPE z00_t_range.
    DATA ls_range LIKE LINE OF lt_range.

    ls_range-sign = 'I'.
    ls_range-option = 'BT'.
    ls_range-low = 'AA'.
    ls_range-high = 'LH'.
    APPEND ls_range TO lt_range.

    ls_range-sign = 'I'.
    ls_range-option = 'EQ'.
    ls_range-low = 'UA'.
    ls_range-high = space.
    APPEND ls_range TO lt_range.

    ls_range-sign = 'E'.
    ls_range-option = 'EQ'.
    ls_range-low = 'JL'.
    ls_range-high = space.
    APPEND ls_range TO lt_range.

    SELECT FROM /dmo/connection FIELDS * WHERE carrier_id IN @lt_range
                 ORDER BY carrier_id  INTO TABLE @DATA(lt_result).

    out->write( lt_range ).
    out->write( '-------------------------------------------------------' ).
    out->write( lt_result ).













  ENDMETHOD.
ENDCLASS.
