CLASS zcl_20_compute_test DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_20_COMPUTE_TEST IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Declaración explícita de variables.
*    DATA number1 TYPE i.
*    DATA number2 TYPE i.
*
*    number1 = -8.
*    number2 =  3.

* Declaración inline de variables.


    DATA(number1) = -8.
    DATA(number2) = 3.

*   DATA(result) = number1 / number2.

DATA result TYPE p LENGTH 8 DECIMALS 2.

    result = number1 / number2.
    out->write( result ).


    DATA(output) = |{ number1 } / { number2 } = { result }|.
    out->write( output ).

  ENDMETHOD.
ENDCLASS.
