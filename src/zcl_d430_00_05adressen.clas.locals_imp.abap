*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
CLASS lcl_demo_01 DEFINITION.

  PUBLIC SECTION.
    METHODS demo_01 IMPORTING out TYPE REF TO if_oo_adt_classrun_out.
  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.

CLASS lcl_demo_01 IMPLEMENTATION.

  METHOD demo_01.

    DATA lt_adressen TYPE z00_t_address.

    lt_adressen = VALUE #(
                           (
                              first_name = 'Vorname-01'
                              last_name  = 'Name-01'
                              city = 'München'
                              post_code = '80939'
                              emails = VALUE #(
                                                (  CONV #( 'demo_1@gmx.net' )  )
                                                (  CONV #( 'demo_2@gmx.net' )  )
                                                (  CONV #( 'demo_3@gmx.net' )  )
                                                (  CONV #( 'demo_4@gmx.net' )  )
                                               )

                           )

                        (
                              first_name = 'Vorname-02'
                              last_name  = 'Name-02'
                              city = 'Berlin'
                              post_code = '10000'
                              emails = VALUE #(
                                                (  CONV #( 'demo_5@gmx.net' )  )
                                                (  CONV #( 'demo_6@gmx.net' )  )
                                                (  CONV #( 'demo_7@gmx.net' )  )
                                                (  CONV #( 'demo_8@gmx.net' )  )
                                               )

                           )

                         ).
*    out->write( lt_adressen ).
    "Variante 1
    LOOP AT lt_adressen ASSIGNING FIELD-SYMBOL(<adress>) WHERE last_name = 'Name-02'.
      out->write( <adress>-first_name && ` ` && <adress>-last_name  && ` ` && <adress>-city && ` ` && <adress>-post_code ).
      LOOP AT <adress>-emails ASSIGNING FIELD-SYMBOL(<email>) WHERE table_line = 'demo_6@gmx.net'.
        out->write( <email> ).
      ENDLOOP.

    ENDLOOP.


    out->write( '---------------------------------------------------------' ).
    "Variante 2

*    DATA(result) = lt_adressen[ last_name = 'Name-02' ]-emails[ 3 ].


    TRY.
        DATA(result1) = lt_adressen[ last_name = 'Name-02' ]-emails[ table_line = 'demo_9@gmx.net' ].
      CATCH cx_root.
    ENDTRY.
    out->write( result1 ).

    DATA(result2) =  VALUE #( lt_adressen[ last_name = 'Name-02' ]-emails[ table_line = 'demo_8@gmx.net' ] OPTIONAL )     .
    CHECK result2 IS NOT INITIAL.
    out->write( result2 ).

    "Variante 3
    out->write( '---------------------------------------------------------' ).
    READ TABLE lt_adressen INTO DATA(result3) WITH KEY last_name = 'Name-02'.
    IF sy-subrc = 0.
      out->write( result3 ).
    ENDIF.

*    read table result3-emails into data(email) index 3.
    READ TABLE result3-emails INTO DATA(email) WITH KEY table_line = 'demo_8@gmx.net'.
    IF sy-subrc = 0.
      out->write( email ).
    ENDIF.

  ENDMETHOD.

ENDCLASS.
