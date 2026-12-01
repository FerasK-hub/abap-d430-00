CLASS zcl_d430_00_09insert DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_d430_00_09insert IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DATA lt_order TYPE TABLE OF z00order.
    DATA lt_customer TYPE TABLE OF z00customer.

    lt_order = VALUE #(
                   ( orderid = '000001'
                     customerid = '000001'
                     amount = '1000.50'  )
                   ( orderid = '000002'
                     customerid = '000001'
                     amount = '2000.50'  )

                   ( orderid = '000003'
                     customerid = '000002'
                     amount = '3000.50'  )
                   ( orderid = '000004'
                     customerid = '000002'
                     amount = '4000.50'  )
                   ( orderid = '000005'
                     customerid = '000003'
                     amount = '5000.50'  )
                     ).
    MODIFY z00order FROM TABLE @lt_order.

    lt_customer = VALUE #(
                           ( customerid = '000001'
                             first_name = 'Vorname-1'
                             last_name = 'Name-1'
                             postcode = '80939'
                             street = 'Musterstrasse-1'
                             city  = 'München'  )
                           ( customerid = '000002'
                             first_name = 'Vorname-2'
                             last_name = 'Name-2'
                             postcode = '60939'
                             street = 'Musterstrasse-2'
                             city  = 'München'  )
                           ( customerid = '000003'
                             first_name = 'Vorname-3'
                             last_name = 'Name-3'
                             postcode = '50939'
                             street = 'Musterstrasse-3'
                             city  = 'München'  )

                           ( customerid = '000004'
                             first_name = 'Vorname-4'
                             last_name = 'Name-4'
                             postcode = '40939'
                             street = 'Musterstrasse-4'
                             city  = 'München'  )
                          ).


    MODIFY z00customer FROM TABLE @lt_customer.
















  ENDMETHOD.
ENDCLASS.
