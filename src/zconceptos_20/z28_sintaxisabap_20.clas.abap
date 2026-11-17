CLASS z28_sintaxisabap_20 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    METHODS main.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS Z28_SINTAXISABAP_20 IMPLEMENTATION.


  METHOD main.

    " Examples of ABAP statements
    DATA name TYPE c LENGTH 10.

    name = 'World'.

    name = SWITCH #( name
                    WHEN '' THEN 'World'
                    ELSE name
                  ).

    name = COND #(
            WHEN name = '' THEN 'World'
            ELSE name
          ).

    " Solo necesitas declarar name una vez
    DATA text TYPE string.

    CONCATENATE 'Hello'
                name
           INTO text.

    "------------------------------------------------------------
    " Examples of expressions
    "------------------------------------------------------------

*    text = 'Hello'.
*    text = name.
*    text = replace(
*             val = 'Hello World'
*             sub = 'World'
*             with = name
*           ).
*    text = COND #(
*             WHEN text = ''
*             THEN 'Hello' && name
*             ELSE text
*           ).

  ENDMETHOD.
ENDCLASS.
