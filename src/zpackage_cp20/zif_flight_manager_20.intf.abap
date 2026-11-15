INTERFACE zif_flight_manager_20
  PUBLIC .

  TYPES: ty_price TYPE p LENGTH 9  DECIMALS 2,
         ty_total TYPE p LENGTH 16 DECIMALS 2.

  " Molde de la fila un vuelo
  TYPES:
    BEGIN OF ty_flight,
      airline       TYPE c LENGTH 2,   " Aerolínea
      flight_number TYPE n LENGTH 4,   " Número de vuelo
      origin        TYPE c LENGTH 3,   " Origen
      destination   TYPE c LENGTH 3,   " Destino
      price         TYPE ty_price,     " Precio
    END OF ty_flight.

  " Molde la tabla de vuelos (Entrada que admite duplicados)
  TYPES tt_flight_input TYPE STANDARD TABLE OF ty_flight WITH EMPTY KEY.

  " Molde tabla de interna ordenada y clave unica
  TYPES tt_flights TYPE SORTED TABLE OF ty_flight
    WITH UNIQUE KEY airline flight_number.

  " Añade un vuelo (valida precio y duplicados) y devuelve cuántos hay
  METHODS add_flight
    IMPORTING
      is_flight              TYPE ty_flight
    EXPORTING
      VALUE(ev_flight_count) TYPE i
    RAISING
      zcx_flight_error_20.

  " Devuelve los vuelos de una aerolínea
  METHODS get_flights_by_airline
    IMPORTING
      iv_airline        TYPE ty_flight-airline
    RETURNING
      VALUE(rt_flights) TYPE tt_flights.

  " Devuelve el vuelo más barato (error si no hay vuelos)
  METHODS get_cheapest_flight
    RETURNING
      VALUE(rs_flight) TYPE ty_flight
    RAISING
      zcx_flight_error_20.

  " Devuelve la facturación total (suma de precios)
  METHODS get_total_revenue
    RETURNING
      VALUE(rv_total) TYPE ty_total.

  "Devuelve todos los vuelos de la tabla
  METHODS get_all_flights
    RETURNING
      VALUE(rt_flights) TYPE tt_flights.

ENDINTERFACE.
