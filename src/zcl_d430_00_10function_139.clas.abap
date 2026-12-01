CLASS zcl_d430_00_10function_139 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_d430_00_10function_139 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    SELECT FROM /dmo/travel FIELDS is_valid( begin_date   ) AS valid,
                                   begin_date,
                                   add_days( begin_date , 7 ) AS add_7_days,
                                   extract_month(    begin_date  ) AS month,
                                   weekday(  begin_date ) AS weekday
                                      INTO TABLE @DATA(lt_result1) .
    out->write( lt_result1 ).
    out->write( '-----------------------------------------------' ).
    return.
    SELECT FROM /dmo/travel

      FIELDS total_price, currency_code,
            currency_conversion( amount = total_price,
                                 source_currency = currency_code,
                                 target_currency = 'USD',
                                 exchange_rate_date = CAST( '20260408' AS DATS ),
                                 on_error = @sql_currency_conversion=>c_on_error-set_to_null
                  ) AS Total_Price_USD

      INTO TABLE @DATA(lt_result2).

    out->write( lt_result2 ).


  ENDMETHOD.
ENDCLASS.
