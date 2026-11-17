CLASS zcl_typeconversiones_20 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_TYPECONVERSIONES_20 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA my_int    TYPE i.
    DATA my_pack   TYPE p LENGTH 8 DECIMALS 2.
    DATA my_char10 TYPE c LENGTH 10 VALUE 'abcdefghij'.
    DATA my_char4  TYPE c LENGTH 4.
    DATA my_string TYPE string.

    " Conversiones de tipo implícitas
    my_int = '1234'.          " C -> I
    my_pack = '-273.15'.      " C -> P
    my_int = my_char10.       " C -> I Error de tiempo de ejecución potencial
*   my_char4 = my_char10.     " C -> C Posible pérdida de información
    my_string = 'Hola '.      " C -> STRING ignora los espacios en blanco finales

    out->write( my_int ).
    out->write( my_pack ).
    out->write( my_char4 ).
    out->write( my_string ).
    out->write( my_char10 ).

    " Declaración correcta de variables adicionales
    DATA my_var1 TYPE i.
    DATA my_var2 TYPE i VALUE 1234.
    DATA my_var3 TYPE string.

    my_var1 = my_var2.
    my_var3 = 'Hola mundo'.

    CLEAR my_var1.  " El valor se restablece a 0.
    CLEAR my_var2.  " El valor se restablece a 0.
    CLEAR my_var3.  " Cadena ahora está vacía de nuevo

  ENDMETHOD.
ENDCLASS.
