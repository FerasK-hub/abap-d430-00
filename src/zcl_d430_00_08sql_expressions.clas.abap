CLASS zcl_d430_00_08sql_expressions DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_d430_00_08sql_expressions IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

**Abbildung 137,138
*
    SELECT FROM /dmo/customer
         FIELDS street && ',' && ' ' && postal_code && ' '  && city as demo_1,  concat_with_space( 'dd', 'gg', 1  ) AS demo_2
             INTO TABLE @DATA(lt_result1).
*
    out->write( lt_result1 ).





*    SELECT FROM /dmo/flight FIELDS carrier_id, connection_id, flight_date,
*           carrier_id && ','  &&  cast( connection_id as char( 4 ) )  as demo  "Cast ist bei && verboten!!
*          into table @data(lt_result2).



*    SELECT FROM /dmo/flight FIELDS carrier_id, connection_id, flight_date,
*          div( seats_occupied * 100 ,seats_max  )  AS percentage_int,
*          division( seats_occupied * 100 ,seats_max , 2 ) AS percentage_dec
*
*         INTO TABLE @DATA(lt_result).
*
*      out->write( lt_result  ).



**Abbildung 132
*
*    SELECT FROM /dmo/customer  FIELDS
*             title,
*             CASE title
*               WHEN 'Mr.' THEN 'Mister'
*               WHEN 'Mrs.' THEN 'Misses'
*                ELSE   ' '
*           END AS title_long
*       INTO TABLE @DATA(lt_result).
*
*    out->write( lt_result ).


**Abbildung 128
*
*    DATA lv_demo_01 TYPE string.
*    lv_demo_01 = 'Wert-1'.
*
*
*
*    SELECT FROM /dmo/flight FIELDS @lv_demo_01 AS col3  ,`banane ` AS col1, 'birne' AS col2
*                             INTO TABLE @DATA(lt_result).
*
*    out->write( lt_result ).
*
*
*
*    SELECT SINGLE FROM /dmo/flight FIELDS @lv_demo_01 AS col3  ,`banane 22 ` AS col1, 'birne' AS col2, 123 as col4
*                             INTO  @DATA(ls_result).
*
*    out->write( ls_result ).
*
*


**Abbildung 126
*
*    SELECT FROM z00_demo_03_cds_126 FIELDS * INTO TABLE @DATA(lt_result).
*    out->write( lt_result ).






**Abbildung 125
*    SELECT FROM /dmo/flight FIELDS carrier_id, connection_id,flight_date, seats_max, seats_occupied,
*                            seats_max - seats_occupied AS seats_occ INTO TABLE @DATA(lt_result).
*
*
*
*    out->write( lt_result ).

*   SELECT FROM /dmo/flight FIELDS  seats_max - seats_occupied  INTO TABLE @DATA(lt_result1).   "Ok
*
*
*
*    out->write( lt_result1 ).



  ENDMETHOD.
ENDCLASS.
