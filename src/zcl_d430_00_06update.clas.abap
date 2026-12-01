CLASS zcl_d430_00_06update DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_d430_00_06update IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    SELECT SINGLE FROM /dmo/flight FIELDS * WHERE carrier_id = 'LH' AND connection_id = '0400' AND flight_date = '20270605' INTO @DATA(ls_result).

    ls_result-seats_occupied = 333.
    UPDATE /dmo/flight FROM @ls_result.


  ENDMETHOD.
ENDCLASS.
