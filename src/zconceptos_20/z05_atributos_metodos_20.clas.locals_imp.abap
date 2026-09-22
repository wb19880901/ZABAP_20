*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations

" ======================================================================
" ENUNCIADO 1 — Atributos y métodos de instancia y estáticos
" CLASE LOCAL: DEFINICIÓN
" ======================================================================
CLASS lcl_connection DEFINITION.
  PUBLIC SECTION.
    " Atributo de instancia: cada objeto guarda su propio código de aerolínea
    DATA carrier_id TYPE /dmo/carrier_id.

    " Atributo estático: variable global compartida por todos los objetos
    CLASS-DATA conn_counter TYPE i.

    " Método de instancia: modifica el carrier_id del objeto actual
    METHODS set_carrier_id
      IMPORTING i_carrier_id TYPE /dmo/carrier_id.

    " Método estático: suma 1 al contador global de la clase
    CLASS-METHODS increase_counter.
ENDCLASS.

" ======================================================================
" CLASE LOCAL: IMPLEMENTACIÓN
" ======================================================================
CLASS lcl_connection IMPLEMENTATION.
  METHOD set_carrier_id.
    " Asignamos el parámetro recibido al atributo de la instancia
    carrier_id = i_carrier_id.
  ENDMETHOD.

  METHOD increase_counter.
    " Incrementamos la variable estática compartida
    conn_counter = conn_counter + 1.
  ENDMETHOD.
ENDCLASS.
