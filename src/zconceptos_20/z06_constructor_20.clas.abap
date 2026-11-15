CLASS z06_constructor_20 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS Z06_CONSTRUCTOR_20 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    " 1. Crear instancias pasando los valores directamente en la expresión NEW #( ... )
    " En el momento del NEW, el entorno ABAP invoca automáticamente al METHODS constructor.
    DATA(go_conn1) = NEW lcl_connection( i_carrier_id = 'LH' ).
    DATA(go_conn2) = NEW lcl_connection( i_carrier_id = 'AA' ).

    " Ya NO existen llamadas manuales a set_carrier_id ni a increase_counter.

    " 2. Mostrar resultados en consola
    out->write( |Instancia 1 (go_conn1) Carrier ID : { go_conn1->carrier_id }| ).
    out->write( |Instancia 2 (go_conn2) Carrier ID : { go_conn2->carrier_id }| ).
    out->write( |Contador global (conn_counter)    : { lcl_connection=>conn_counter }| ).

  ENDMETHOD.
ENDCLASS.
