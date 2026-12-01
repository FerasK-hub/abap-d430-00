CLASS zcl_d430_00_04include DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_d430_00_04include IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    "Variante 1.
    TYPES BEGIN OF ty_demo_01.
    TYPES col1 TYPE string.
    TYPES col2 TYPE /dmo/connection_id.
    INCLUDE TYPE z00s_address.
    TYPES col3 TYPE c LENGTH 30.
    TYPES col4 TYPE c LENGTH 20.
    TYPES END OF ty_demo_01.

    DATA ls_demo_01 TYPE ty_demo_01.

    "Variante 2.
    TYPES: BEGIN OF ty_demo_02,
             col1 TYPE string,
             col2 TYPE /dmo/connection_id.
             INCLUDE TYPE z00s_address.
             INCLUDE TYPE /dmo/connection.
*             include type /dmo/carrier.  "Fehler wegen client
    TYPES:   col3 TYPE c LENGTH 30,
             col4 TYPE c LENGTH 20,
           END OF ty_demo_02.

    DATA ls_demo_02 TYPE ty_demo_02.


    DATA: it_demo_1 TYPE TABLE OF /dmo/agency,
          it_demo_2 TYPE TABLE OF /dmo/agency,
          it_demo_3 TYPE TABLE OF /dmo/agency.


    "Variante 3.
    TYPES: BEGIN OF ty_demo_03,
             col1 TYPE string,
             col2 TYPE /dmo/connection_id.
             INCLUDE TYPE z00s_address.
    TYPES: END OF ty_demo_03.


    "Variante 1.
    TYPES BEGIN OF ty_demo_04.
    TYPES street TYPE string.
    TYPES col2 TYPE /dmo/connection_id.
    TYPES col5 TYPE z00s_address.
    TYPES col3 TYPE c LENGTH 30.
    TYPES col4 TYPE c LENGTH 20.
    TYPES END OF ty_demo_04.

    DATA ls_demo_04 TYPE ty_demo_04.

    ls_demo_04-col5-street = 'Demo-1'.
    ls_demo_04-street = 'Demo-2'.



    DATA lt_demo_01 TYPE z00_t_demo_04.



  ENDMETHOD.
ENDCLASS.
