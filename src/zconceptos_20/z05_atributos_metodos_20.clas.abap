CLASS z05_atributos_metodos_20 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS z05_atributos_metodos_20 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    " 1. Declaración de variables de referencia
    DATA go_conn1 TYPE REF TO lcl_connection.
    DATA go_conn2 TYPE REF TO lcl_connection.

    " 2. Creación de dos instancias independientes
    go_conn1 = NEW #( ).
    go_conn2 = NEW #( ).

    " 3. Llamada a método de instancia usando el conector de instancia (->)
    go_conn1->set_carrier_id( 'LH' ).
    go_conn2->set_carrier_id( 'AA' ).

    " 4. Llamada al método estático usando el conector estático (=>)
    lcl_connection=>increase_counter( ).
    lcl_connection=>increase_counter( ).

    " 5. Mostrar resultados en consola
    out->write( |Instancia 1 (go_conn1) Carrier ID : { go_conn1->carrier_id }| ).
    out->write( |Instancia 2 (go_conn2) Carrier ID : { go_conn2->carrier_id }| ).
    out->write( |Contador global (conn_counter)    : { lcl_connection=>conn_counter }| ).

  ENDMETHOD.
ENDCLASS.
