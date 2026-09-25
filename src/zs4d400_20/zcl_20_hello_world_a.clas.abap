CLASS zcl_20_hello_world_a DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_20_hello_world_a IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    out->write( 'Hello World' ).

  ENDMETHOD.
ENDCLASS.
