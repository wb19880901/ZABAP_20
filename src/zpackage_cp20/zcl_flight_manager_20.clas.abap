CLASS zcl_flight_manager_20 DEFINITION " Define la clase gestora de vuelos
  PUBLIC " Hace pública la definición de la clase
  FINAL " Impide la herencia desde esta clase
  CREATE PUBLIC. " Permite instanciar la clase desde fuera con NEW

  PUBLIC SECTION. " Abre la sección pública
    INTERFACES zif_flight_manager_20. " Declara la implementación de la interfaz zif_flight_manager_20

    " Constructor opcional para precargar una tabla inicial de vuelos
    METHODS constructor " Declara el constructor de la clase
      IMPORTING " Define los parámetros de entrada del constructor
        it_flights TYPE zif_flight_manager_20=>tt_flights OPTIONAL " Tabla opcional de vuelos iniciales
      RAISING
        zcx_flight_error_20.

  PROTECTED SECTION. " Abre la sección protegida
  PRIVATE SECTION. " Abre la sección privada para encapsular el estado interno
    " Atributo privado requerido por el enunciado
    DATA flights TYPE zif_flight_manager_20=>tt_flights. " Tabla interna privada de vuelos
ENDCLASS.

CLASS zcl_flight_manager_20 IMPLEMENTATION.

  METHOD constructor. " Implementa el método constructor

*    IF it_flights IS SUPPLIED. " Comprueba si se recibió la tabla opcional i_flights
*      me->flights = it_flights. " Asigna la tabla recibida al atributo privado flights
*    ENDIF.

    "Precarga vuelos iniciales  y la valida con add_flight
    LOOP AT it_flights INTO DATA(flight).
      zif_flight_manager_20~add_flight( is_flight = flight ).
    ENDLOOP.
  ENDMETHOD.

  METHOD zif_flight_manager_20~add_flight. " Implementa add_flight de la interfaz
    " Validación 1: El precio debe ser estrictamente positivo
    IF is_flight-price <= 0.
      RAISE EXCEPTION NEW zcx_flight_error_20( " Lanza la excepción personalizada zcx_flight_error_20
          iv_error_message = |Error: el precio debe ser positivo | &&
                             |{ is_flight-airline }-{ is_flight-flight_number }|
        ).
    ENDIF.

    INSERT is_flight INTO TABLE flights. " Inserta el vuelo válido en la tabla interna flights

    "Opción 1: La comprobación sy-subrc = 4 solo se activa si flights es una tabla de tipo SORTED o HASHED con clave UNIQUE.
    "Si es una tabla STANDARD, INSERT siempre añadirá el registro (aunque esté duplicado) y devolverá sy-subrc = 0.

    IF sy-subrc = 4. "El vuelo esta duplicado
      RAISE EXCEPTION NEW zcx_flight_error_20( iv_error_message = |Vuelo duplicado: { is_flight-airline }-{ is_flight-flight_number }| ).
    ENDIF.

    "Opción 2: If line_exists ().

*    IF line_exists( flights[ airline = is_flight-airline
*                    flight_number = is_flight-flight_number ] ). " Verifica si ya existe el vuelo
*      RAISE EXCEPTION NEW zcx_flight_error_20( " Lanza excepción si el vuelo está duplicado
*          iv_error_message = |Error: vuelo duplicado -> { is_flight-airline }-{ is_flight-flight_number }| " Mensaje de error por duplicidad
*        ).
*    ENDIF.

    " Devuelve total de vuelos tras el alta
    ev_flight_count = lines( flights ).

  ENDMETHOD.

  METHOD zif_flight_manager_20~get_flights_by_airline. " Implementa get_flights_by_airline de la interfaz
    " Opción 1: Filtrado funcional usando el operador VALUE # y la clave primaria.

    rt_flights = VALUE #(
    FOR flight IN flights WHERE ( airline = iv_airline )
    ( flight )
    ). " recibe cod aerolinea, devuelve tabla con sus vuelos

    " Opción 2: LOOP AT (table name) INTO DATA(structure name) WHERE ...
*    LOOP AT flights INTO DATA(ls_flight) WHERE airline = iv_airline.
*      APPEND ls_flight TO rt_flights.
*    ENDLOOP.
  ENDMETHOD.

  METHOD zif_flight_manager_20~get_cheapest_flight. " Implementa get_cheapest_flight de la interfaz
    "Recorre tabla, devuelve estructura del vuelo mas barato

    IF flights IS INITIAL. "Noy hay vuelos
      RAISE EXCEPTION NEW zcx_flight_error_20( iv_error_message = `No hay vuelos registrados` ).
    ENDIF.

    " Búsqueda del precio mínimo mediante el operador REDUCE
    rs_flight = REDUCE zif_flight_manager_20=>ty_flight(
                  INIT cheapest = flights[ 1 ]
                   FOR flight IN flights FROM 2
                  NEXT cheapest = COND #(
                  WHEN flight-price < cheapest-price THEN flight
                  ELSE cheapest ) ). " Cierra la expresión REDUCE
  ENDMETHOD.

  METHOD zif_flight_manager_20~get_total_revenue. " Implementa get_total_revenue de la interfaz

    " Suma los precios de todos los vuelos registrados mediante el operador REDUCE
    rv_total = REDUCE zif_flight_manager_20=>ty_total(
                 INIT total TYPE zif_flight_manager_20=>ty_total
                  FOR flight IN flights
                 NEXT total = total + flight-price ).
  ENDMETHOD.

  METHOD zif_flight_manager_20~get_all_flights.

    "Devuelve todos los vuelos registrados
    rt_flights = flights.

  ENDMETHOD.

ENDCLASS.
