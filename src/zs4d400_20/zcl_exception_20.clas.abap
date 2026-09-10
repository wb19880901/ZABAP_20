CLASS zcl_exception_20 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_exception_20 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*    "=======================================================================
*    " EJEMPLO 1 - DIVISIÓN POR CERO
*    " Excepción: CX_SY_ZERODIVIDE
*    "=======================================================================
*
*    DATA result      TYPE i.
*    DATA numerator   TYPE i VALUE 1.
*    DATA denominator TYPE i VALUE 0.
*
*    result = numerator / denominator.

    "=======================================================================
    " EJEMPLO 2 - CONVERSIÓN DE TEXTO A NÚMERO
    " Excepción: CX_SY_CONVERSION_NO_NUMBER
    "=======================================================================

*    DATA target TYPE i.
*    DATA source TYPE string VALUE 'ABC'.
*
*    target = source.

    "=======================================================================
    " EJEMPLO 3 - ACCESO A UNA LÍNEA INEXISTENTE DE UNA TABLA INTERNA
    " Excepción: CX_SY_ITAB_LINE_NOT_FOUND
    "=======================================================================

*    DATA number  TYPE i.
*    DATA numbers TYPE TABLE OF i.
*
*    CLEAR numbers.
*
*    number = numbers[ 1 ].
    "=======================================================================
    " EJEMPLO 4 - EXCEPCIÓN INTERCEPTABLE CON TRY ... CATCH
    " Excepción: CX_SY_ZERODIVIDE
    "=======================================================================


    "-----------------------------------------------------------------------
    " CASO 1 - NO SE PRODUCE LA EXCEPCIÓN
    "-----------------------------------------------------------------------

*    DATA result_1      TYPE i.
*    DATA numerator_1   TYPE i VALUE 1.
*    DATA denominator_1 TYPE i.
*
*    denominator_1 = 2.
*
*    TRY.
*
*        result_1 = numerator_1 / denominator_1.
*
*        out->write( |Result: { result_1 }| ).
*
*      CATCH cx_sy_zerodivide.
*
*        out->write( 'Not possible' ).
*
*    ENDTRY.
*
*    out->write( 'End of case 1' ).


    "-----------------------------------------------------------------------
    " CASO 2 - SE PRODUCE Y SE INTERCEPTA LA EXCEPCIÓN
    "-----------------------------------------------------------------------

    DATA result_2      TYPE i.
    DATA numerator_2   TYPE i VALUE 1.
    DATA denominator_2 TYPE i.

    denominator_2 = 0.

    TRY.

        result_2 = numerator_2 / denominator_2.

        out->write( |Result: { result_2 }| ).

      CATCH cx_sy_zerodivide.

        out->write( 'Not possible' ).

    ENDTRY.

    out->write( 'End of case 2' ).


  ENDMETHOD.



ENDCLASS.
