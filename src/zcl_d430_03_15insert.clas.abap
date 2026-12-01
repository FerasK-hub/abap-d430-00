CLASS zcl_d430_03_15insert DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_d430_03_15insert IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DATA ls_z03depment TYPE z03depment.
    ls_z03depment-id = 'FINANCE'.
    ls_z03depment-description = 'Finance'.
    INSERT INTO z03depment VALUES @ls_z03depment.

  ENDMETHOD.
ENDCLASS.
