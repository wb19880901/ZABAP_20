CLASS zcl_plantilla_cadenas_20 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_plantilla_cadenas_20 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    "=======================================================================
    " OPCIONES DE FORMATO PARA FECHAS - DATE
    "=======================================================================

    DATA the_date TYPE d VALUE '19891130'.

    out->write( |Sin formato:   { the_date }| ).
    out->write( |DATE = ISO:    { the_date DATE = ISO }| ).
    out->write( |DATE = USER:   { the_date DATE = USER }| ).


    "=======================================================================
    " OPCIONES DE FORMATO PARA NÚMEROS
    "=======================================================================

    DATA my_number TYPE p LENGTH 3 DECIMALS 2 VALUE '-273.15'.

    out->write( |Sin formato:        { my_number }| ).
    out->write( |NUMBER = USER:      { my_number NUMBER = USER }| ).
    out->write( |SIGN = RIGHT:       { my_number SIGN = RIGHT }| ).
    out->write( |STYLE = SCIENTIFIC: { my_number STYLE = SCIENTIFIC }| ).

        "=======================================================================
    " OPERADOR && - CONCATENACIÓN DE STRINGS
    "=======================================================================

    " Declara una variable de tipo STRING donde guardaremos el resultado
    DATA result TYPE string.

    " Declara una variable STRING y le asigna el valor inicial 'Hello'
    DATA part1 TYPE string VALUE `Hello`.

    " Declara una variable STRING y le asigna el valor inicial 'World'
    DATA part2 TYPE string VALUE `World`.


    " Concatena part1 y part2 directamente, sin añadir ningún espacio
    result = part1 && part2.

    " Muestra el resultado en la consola: HelloWorld
    out->write( result ).


    " Concatena part1 y part2 añadiendo un espacio entre ambos mediante | |
    result = part1 && | | && part2.

    " Muestra el resultado en la consola: Hello World
    out->write( result ).


  ENDMETHOD.
ENDCLASS.
