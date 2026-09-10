CLASS zcl_iterations_20 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_iterations_20 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    "=======================================================================
    " EJEMPLO 1 - DO ... TIMES
    " Número especificado de iteraciones
    " Contador implícito: sy-index
    "=======================================================================

*    DO 5 TIMES.
*
*      out->write( |Iteración número: { sy-index }| ).
*
*    ENDDO.


    "=======================================================================
    " EJEMPLO 2 - DO ... EXIT ... ENDDO
    " Cancelación basada en una condición lógica
    " Contador implícito: sy-index
    "=======================================================================

*    DO.
*
*      out->write( |Iteración número: { sy-index }| ).
*
*      IF sy-index = 10.
*        EXIT.
*      ENDIF.
*
*    ENDDO.


    "=======================================================================
    " EJEMPLO 3 - LOOP AT ... INTO ... ENDLOOP
    " Iteración basada en el contenido de una tabla interna
    " Contador/índice implícito: sy-tabix
    "=======================================================================

    DATA numbers TYPE TABLE OF i.

    APPEND 10 TO numbers.
    APPEND 20 TO numbers.
    APPEND 30 TO numbers.

    DATA number TYPE i.

    LOOP AT numbers INTO number.

      out->write( |Fila: { sy-tabix } - Valor: { number }| ).

    ENDLOOP.

  ENDMETHOD.
ENDCLASS.
