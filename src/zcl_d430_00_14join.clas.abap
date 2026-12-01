CLASS zcl_d430_00_14join DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_d430_00_14join IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    SELECT FROM z00_c_join_161 FIELDS CarrierId, ConnectionId, \_flights-flight_date
        where CarrierId = 'LH' and ConnectionId = '0400' INTO TABLE @DATA(lt_result).
    out->write( lt_result ).

  ENDMETHOD.
ENDCLASS.
