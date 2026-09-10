CLASS zcl_operadores_20 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_operadores_20 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  "=======================================================================
  " OPERADORES DE COMPARACIÓN
  "=======================================================================

  DATA number1 TYPE i VALUE 10.
  DATA number2 TYPE i VALUE 20.

  IF number1 = 10.                         " =  Comprueba si los valores son iguales
    out->write( '10 = 10 -> TRUE' ).
  ENDIF.

  IF number1 <> number2.                   " <> Comprueba si los valores son distintos
    out->write( '10 <> 20 -> TRUE' ).
  ENDIF.

  IF number1 < number2.                    " <  Comprueba si el primer valor es menor
    out->write( '10 < 20 -> TRUE' ).
  ENDIF.

  IF number2 > number1.                    " >  Comprueba si el primer valor es mayor
    out->write( '20 > 10 -> TRUE' ).
  ENDIF.

  IF number1 <= 10.                        " <= Comprueba si es menor o igual
    out->write( '10 <= 10 -> TRUE' ).
  ENDIF.

  IF number2 >= 20.                        " >= Comprueba si es mayor o igual
    out->write( '20 >= 20 -> TRUE' ).
  ENDIF.


  "=======================================================================
  " OPERADORES LÓGICOS - NOT, AND, OR
  "=======================================================================

  DATA age TYPE i VALUE 25.

  IF age >= 18 AND age <= 65.              " AND exige que las dos condiciones sean verdaderas
    out->write( 'AND -> Edad entre 18 y 65' ).
  ENDIF.

  IF age < 18 OR age > 65.                 " OR exige que al menos una condición sea verdadera
    out->write( 'OR -> Menor de 18 o mayor de 65' ).
  ELSE.
    out->write( 'OR -> FALSE' ).
  ENDIF.

  IF NOT age < 18.                         " NOT niega el resultado de la condición
    out->write( 'NOT -> No es menor de 18' ).
  ENDIF.


  "=======================================================================
  " SECUENCIA DE EVALUACIÓN - NOT antes de AND, AND antes de OR
  "=======================================================================

  DATA value TYPE i VALUE 10.

  IF value = 10 OR value = 20 AND value > 5. " AND se evalúa antes que OR
    out->write( 'Prioridad AND antes de OR -> TRUE' ).
  ENDIF.

  "=======================================================================
  " SECUENCIA DE EVALUACIÓN - NOT ANTES DE AND
  "=======================================================================

  DATA value_not TYPE i VALUE 10.

  IF NOT value_not = 20 AND value_not > 5. " Primero se evalúa NOT y después AND
    out->write( 'NOT antes de AND -> TRUE' ).
  ENDIF.


  " La expresión anterior :
  " NOT ( value_not = 20 ) AND ( value_not > 5 )
  "
  " value_not = 20       -> FALSE
  " NOT FALSE            -> TRUE
  " value_not > 5        -> TRUE
  " TRUE AND TRUE        -> TRUE


  "=======================================================================
  " IS INITIAL / IS NOT INITIAL
  "=======================================================================

  DATA name TYPE string.

  IF name IS INITIAL.                      " Comprueba si la variable tiene su valor inicial
    out->write( 'name IS INITIAL -> TRUE' ).
  ENDIF.

  name = 'Carlos'.

  IF name IS NOT INITIAL.                  " Comprueba que la variable ya no tiene su valor inicial
    out->write( 'name IS NOT INITIAL -> TRUE' ).
  ENDIF.


  "=======================================================================
  " BETWEEN
  "=======================================================================

  DATA price TYPE i VALUE 50.

  IF price BETWEEN 10 AND 100.             " Comprueba si 50 está entre 10 y 100
    out->write( '50 BETWEEN 10 AND 100 -> TRUE' ).
  ENDIF.


  "=======================================================================
  " FUNCIÓN DE PREDICADO contains( )
  "=======================================================================

  DATA text TYPE string VALUE 'Hola mundo'.

  IF contains( val = text sub = 'mundo' ). " Comprueba si el texto contiene la cadena 'mundo'
    out->write( 'contains( ) -> TRUE' ).
  ENDIF.


  "=======================================================================
  " FUNCIÓN DE PREDICADO line_exists( )
  "=======================================================================

  DATA numbers TYPE TABLE OF i.

  APPEND 10 TO numbers.
  APPEND 20 TO numbers.
  APPEND 30 TO numbers.

  IF line_exists( numbers[ table_line = 20 ] ). " Comprueba si existe una línea con valor 20
    out->write( 'line_exists( ) -> TRUE' ).
  ENDIF.

  ENDMETHOD.
ENDCLASS.
