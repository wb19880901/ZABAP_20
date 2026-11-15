CLASS zcl_tablas_20 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_TABLAS_20 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    " Variable entera
    DATA number TYPE i VALUE 1234.
    " Tabla interna de enteros
    DATA numbers TYPE TABLE OF i.
    " Variable para string
    DATA text TYPE string.

    " Tabla interna de strings (tabla local)
    TYPES tt_strings TYPE TABLE OF string.
    DATA texts1 TYPE tt_strings.

    " Tabla interna de strings (tabla estándar global)
    DATA texts2 TYPE string_table.

    "----------------- Ejemplo básico con enteros -----------------

    APPEND 4711 TO numbers.
    APPEND number TO numbers.
    APPEND 2 * number TO numbers.

    out->write( |Valor de number: { number }| ).
    out->write( `Contenido de la tabla numbers:` ).
    out->write( numbers ).

    CLEAR numbers.
    out->write( `Tabla numbers después de CLEAR:` ).
    out->write( numbers ).

    APPEND 4711 TO numbers.
    APPEND 1234 TO numbers.
    APPEND 2468 TO numbers.
    out->write( `Tabla numbers después de los APPEND:` ).
    out->write( numbers ).

    number = numbers[ 2 ].
    out->write( |Valor de numbers[ 2 ]: { number }| ).

    out->write( `--- RECORRIDO DE LA TABLA CON LOOP AT ---` ).
    LOOP AT numbers INTO number.
      out->write( |{ number }| ).
    ENDLOOP.

    out->write( `--- RECORRIDO DE LA TABLA CON LOOP AT ... ASSIGNING ---` ).
    LOOP AT numbers ASSIGNING FIELD-SYMBOL(<number>).
      out->write( |{ <number> }| ).
    ENDLOOP.

    "------ Ejemplos adicionales, uso de tablas de cadenas ---------

    APPEND 'ABAP' TO texts1.
    APPEND 'INTERNAL TABLE' TO texts1.
    APPEND 'STRING EXAMPLE' TO texts1.

    APPEND 'First global' TO texts2.
    APPEND 'Second global' TO texts2.

    out->write(  `-----------------` ).
    out->write(  `Ejemplo tabla local de strings:` ).
    out->write(  `-----------------` ).
    LOOP AT texts1 INTO text.
      out->write( |Texto: { text }| ).
    ENDLOOP.

    out->write(  `-----------------` ).
    out->write(  `Ejemplo tabla global de strings:` ).
    out->write(  `-----------------` ).
    LOOP AT texts2 INTO text.
      out->write( |Texto2: { text }| ).
    ENDLOOP.

    "----- Ejemplo inline declaration (moderno, recomendado) ------

    out->write(  `-----------------------------` ).
    out->write(  `Example 5: Inline Declaration` ).
    out->write(  `-----------------------------` ).

    LOOP AT numbers INTO DATA(number_inline).
      out->write( |Row: { sy-tabix } Content { number_inline }| ).
    ENDLOOP.

  ENDMETHOD.
ENDCLASS.
