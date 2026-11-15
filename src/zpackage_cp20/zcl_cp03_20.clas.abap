CLASS zcl_cp03_20 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_cp03_20 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    " Crea la referencia a la interfaz
    DATA flight_manager TYPE REF TO zif_flight_manager_20.

    TRY.
*    --------------------------------------------------------------------------------------------------------- *
        "Rellena la tabla inicial
        flight_manager = NEW zcl_flight_manager_20(
            it_flights = VALUE #(
                ( airline = 'LH' flight_number = '0400' origin = 'FRA' destination = 'JFK' price = '899.00' )
                ( airline = 'LH' flight_number = '2030' origin = 'MUC' destination = 'FRA' price = '95.00' ) ) ).
        "Vuelos cargados en constructor
        out->write(
          name = '--- 1. Vuelos precargados ---'
          data = flight_manager->get_all_flights( ) ).
*    --------------------------------------------------------------------------------------------------------- *
        "Añade nuevos vuelos
        DATA(additional_flights) = VALUE zif_flight_manager_20=>tt_flight_input(
          ( airline = 'IB' flight_number = '3740' origin = 'MAD' destination = 'BCN' price = '120.00' )
          ( airline = 'AA' flight_number = '0017' origin = 'JFK' destination = 'SFO' price = '450.50' )
          ( airline = 'LH' flight_number = '0455' origin = 'FRA' destination = 'MAD' price = '310.75' )
          ( airline = 'SQ' flight_number = '0026' origin = 'SIN' destination = 'FRA' price = '1250.00' )
*          ( airline = 'SQ' flight_number = '0026' origin = 'SIN' destination = 'FRA' price = '1250.00' )
          ( airline = 'AA' flight_number = '0064' origin = 'SFO' destination = 'JFK' price = '510.00' ) ).

        LOOP AT additional_flights ASSIGNING FIELD-SYMBOL(<flight>).

          flight_manager->add_flight(
            EXPORTING
              is_flight       = <flight>
            IMPORTING
              ev_flight_count = DATA(flight_count) ).
        ENDLOOP.
        "Todos los vuelos de la tabla
        out->write(
          name = '--- 2. Tabla con vuelos añadidos ---'
          data = flight_manager->get_all_flights( ) ).
        out->write( |\n| ).
        out->write( |Vuelos registrados: { flight_count }| ).

      CATCH zcx_flight_error_20 INTO DATA(flight_error).
        " Si la carga inicial falla, se muestra el error y se termina
        out->write( |Error al cargar los vuelos: { flight_error->mv_error_message }| ).
        RETURN.
    ENDTRY.
    out->write( |\n| ).
*    --------------------------------------------------------------------------------------------------------- *
*    " 2. ERROR: PRECIO NEGATIVO
*    --------------------------------------------------------------------------------------------------------- *
    out->write( `--- 3. Vuelo con precio negativo ---` ).
    TRY.
        flight_manager->add_flight( is_flight = VALUE #(
          airline = 'IB' flight_number = '9999' origin = 'BCN' destination = 'MAD' price = '-50.00' ) ).

      CATCH zcx_flight_error_20 INTO flight_error.
        out->write( flight_error->mv_error_message ).
    ENDTRY.
    out->write( |\n| ).
*    --------------------------------------------------------------------------------------------------------- *
    " 3. ERROR: VUELO DUPLICADO (LH 0400 ya existe)
*    --------------------------------------------------------------------------------------------------------- *
    out->write( `--- 4. Vuelo duplicado ---` ).
    TRY.
        flight_manager->add_flight( is_flight = VALUE #(
          airline = 'LH' flight_number = '0400' origin = 'FRA' destination = 'JFK' price = '100.00' ) ).
      CATCH zcx_flight_error_20 INTO flight_error.
        out->write( flight_error->mv_error_message ).
    ENDTRY.

    "=========================================
    " 4. VUELOS DE UNA AEROLÍNEA
    "=========================================
    out->write( |\n| ).
    out->write(
      name = `--- 5. Vuelos de la aerolínea LH ---`
      data = flight_manager->get_flights_by_airline( iv_airline = 'LH' ) ).

    "=========================================
    " 5. VUELO MÁS BARATO
    " Puede lanzar la excepción si no hay vuelos
    "=========================================
    TRY.
        out->write(
          name = `Vuelo más barato`
          data = flight_manager->get_cheapest_flight( ) ).
      CATCH zcx_flight_error_20 INTO flight_error.
        out->write( flight_error->mv_error_message ).
    ENDTRY.

    "=========================================
    " 6. FACTURACIÓN TOTAL
    " Los datos del ejemplo usan una única moneda: EUR
    "=========================================

    out->write( |\n| ).
    out->write(
      |Facturación total: { flight_manager->get_total_revenue( ) NUMBER = RAW DECIMALS = 2 } EUR| ).

  ENDMETHOD.
ENDCLASS.
