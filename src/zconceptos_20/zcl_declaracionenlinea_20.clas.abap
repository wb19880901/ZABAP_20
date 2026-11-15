CLASS zcl_declaracionenlinea_20 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_DECLARACIONENLINEA_20 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

      "=======================================================================
    " DECLARACIÓN EXPLÍCITA CON SENTENCIA DATA
    "=======================================================================

    DATA my_var1 TYPE string.
    DATA my_var2 TYPE i.
    DATA my_var3 TYPE i.
    DATA my_var4 TYPE i.

    my_var1 = 'Hello World'.
    my_var2 = 17.
    my_var3 = my_var2.
    my_var4 = my_var2 + my_var3.

    " Mostrar resultados en consola
    out->write( '--- DECLARACIÓN EXPLÍCITA CON DATA ---' ).

    out->write( |my_var1 = { my_var1 }| ).
    out->write( |my_var2 = { my_var2 }| ).
    out->write( |my_var3 = { my_var3 }| ).
    out->write( |my_var4 = { my_var4 }| ).


    "=======================================================================
    " DECLARACIÓN EN LÍNEA CON DATA( )
    "=======================================================================

    DATA(my_var1_inline) = 'Hola mundo'.
    DATA(my_var2_inline) = 17.
    DATA(my_var3_inline) = my_var2_inline.
    DATA(my_var4_inline) = my_var2_inline + my_var3_inline.

    " Mostrar resultados en consola
    out->write( '--- DECLARACIÓN EN LÍNEA CON DATA( ) ---' ).

    out->write( |my_var1_inline = { my_var1_inline }| ).
    out->write( |my_var2_inline = { my_var2_inline }| ).
    out->write( |my_var3_inline = { my_var3_inline }| ).
    out->write( |my_var4_inline = { my_var4_inline }| ).


  ENDMETHOD.
ENDCLASS.
