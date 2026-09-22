*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations

" ======================================================================
" ENUNCIADO 2 — Sustituir los métodos por constructores
" CLASE LOCAL: DEFINICIÓN CON CONSTRUCTORES
" ======================================================================
CLASS lcl_connection DEFINITION.
  PUBLIC SECTION.
    DATA carrier_id TYPE /dmo/carrier_id.
    CLASS-DATA conn_counter TYPE i.

    " Constructor de instancia: reemplaza a set_carrier_id
    METHODS constructor
      IMPORTING
        i_carrier_id TYPE /dmo/carrier_id.

    " Constructor estático: reemplaza la llamada explícita de inicialización
    CLASS-METHODS class_constructor.
ENDCLASS.

" ======================================================================
" CLASE LOCAL: IMPLEMENTACIÓN CON CONSTRUCTORS
" ======================================================================
CLASS lcl_connection IMPLEMENTATION.
  METHOD constructor.

    " 1. Asignación del atributo de instancia
    carrier_id = i_carrier_id.

    " 2. Incremento automático por cada objeto creado
    conn_counter = conn_counter + 1.
  ENDMETHOD.

  METHOD class_constructor.

    " Opcional: Inicialización única de la clase al cargarse en memoria
    conn_counter = 0.
  ENDMETHOD.
ENDCLASS.
