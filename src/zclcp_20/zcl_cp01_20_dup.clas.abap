CLASS zcl_cp01_20_dup DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
    TYPES:
      BEGIN OF ty_vuelo,
        aerolinea     TYPE string, "c LENGTH 2,
        n_vuelo       TYPE string, "n LENGTH 4,
        origen        TYPE string, "c LENGTH 3,
        destino       TYPE string, "c LENGTH 3,
        precio        TYPE p LENGTH 8 DECIMALS 2, "f,
        plazas_libres TYPE i,
      END OF ty_vuelo.

    TYPES ty_vuelo_tab TYPE STANDARD TABLE OF ty_vuelo WITH EMPTY KEY.
ENDCLASS.



CLASS zcl_cp01_20_dup IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*    DATA vuelos TYPE ty_vuelo_tab. "Declaracion explicita
    DATA vuelo TYPE ty_vuelo. "Declaracion explicita

    DATA(vuelos) = VALUE ty_vuelo_tab( "Declaracion inline
      ( aerolinea = 'LH' n_vuelo = '0400' origen = 'FRA' destino = 'JFK' precio = '899.00' plazas_libres = 15 )
      ( aerolinea = 'AA' n_vuelo = '0017' origen = 'JFK' destino = 'SFO' precio = '450.50' plazas_libres = 0 )
      ( aerolinea = 'IB' n_vuelo = '3740' origen = 'MAD' destino = 'BCN' precio = '120.00' plazas_libres = 42 )
      ( aerolinea = 'LH' n_vuelo = '0455' origen = 'FRA' destino = 'MAD' precio = '310.75' plazas_libres = 8 )
      ( aerolinea = 'AA' n_vuelo = '0064' origen = 'SFO' destino = 'JFK' precio = '510.00' plazas_libres = 3 )
      ( aerolinea = 'IB' n_vuelo = '3950' origen = 'BCN' destino = 'LHR' precio = '275.30' plazas_libres = 0 )
      ( aerolinea = 'LH' n_vuelo = '2030' origen = 'MUC' destino = 'FRA' precio = '95.00' plazas_libres = 60 )
      ( aerolinea = 'SQ' n_vuelo = '0026' origen = 'SIN' destino = 'FRA' precio = '1250.00' plazas_libres = 5 )
    ).
    out->write( vuelos ).

    out->write( |\n| ).
    out->write( '--- 1.1 Clasificación por precio ---' ).

    LOOP AT vuelos INTO vuelo.

      DATA(categoria) = COND string(
        WHEN vuelo-precio < 150 THEN 'Económico'
        WHEN vuelo-precio <= 500 THEN 'Estándar'
        WHEN vuelo-precio <= 1000 THEN 'Premium'
        ELSE 'First Class'
      ).

      out->write(
        |{ vuelo-aerolinea }-{ vuelo-n_vuelo }  |
        && |{ vuelo-precio DECIMALS = 2 WIDTH = 7 } EUR  { categoria }|
      ).

    ENDLOOP.

    out->write( |\n| ).
    out->write( '--- 1.2 OPCION 1 Filtrado con operadores lógicos ---' ).

    DATA(vuelos_filtrados1) = VALUE ty_vuelo_tab(
      FOR ls_vuelo IN vuelos
      WHERE ( plazas_libres > 0
          AND ( origen = 'FRA' OR destino = 'FRA' )
          AND NOT precio > 1000 )
      ( ls_vuelo )
    ).

    LOOP AT vuelos_filtrados1 INTO vuelo.
      out->write(
        |{ vuelo-aerolinea }-{ vuelo-n_vuelo }  |
        && |{ vuelo-plazas_libres WIDTH = 2 } plazas libres  |
        && |{ vuelo-origen } -> { vuelo-destino }  |
        && |{ vuelo-precio DECIMALS = 2 WIDTH = 6 } EUR|
      ).
    ENDLOOP.

    out->write( |\n| ).
    out->write( '--- 1.2 OPCION 2 Filtrado con operadores lógicos ---' ).

    DATA vuelos_filtrados2 TYPE ty_vuelo_tab.

    LOOP AT vuelos INTO vuelo.

      IF vuelo-plazas_libres > 0
         AND ( vuelo-origen = 'FRA' OR vuelo-destino = 'FRA' )
         AND vuelo-precio <= 1000.

        APPEND vuelo TO vuelos_filtrados2.
      ENDIF.

    ENDLOOP.

    LOOP AT vuelos_filtrados2 INTO vuelo.
      out->write(
        |{ vuelo-aerolinea }-{ vuelo-n_vuelo }  |
        && |{ vuelo-plazas_libres WIDTH = 2 } plazas libres  |
        && |{ vuelo-origen } -> { vuelo-destino }  |
        && |{ vuelo-precio DECIMALS = 2 WIDTH = 6 } EUR|
      ).
    ENDLOOP.

    out->write( |\n| ).
    out->write( '--- 1.2 OPCION 3 Filtrado con operadores lógicos ---' ).

    LOOP AT vuelos INTO vuelo.

      IF vuelo-plazas_libres > 0
        AND ( vuelo-origen = 'FRA' OR vuelo-destino = 'FRA' )
        AND vuelo-precio <= 1000.

        out->write(
          |{ vuelo-aerolinea }-{ vuelo-n_vuelo }  |
          && |{ vuelo-plazas_libres WIDTH = 2 } plazas libres  |
          && |{ vuelo-origen } -> { vuelo-destino }  |
          && |{ vuelo-precio DECIMALS = 2 WIDTH = 6 } EUR|
        ).
      ENDIF.

    ENDLOOP.

 out->write( |\n| ).
    out->write( '--- 1.3 Transformación de cadenas ---' ).

    LOOP AT vuelos_filtrados1 INTO vuelo.

*      IF vuelo-plazas_libres > 0
*        AND ( vuelo-origen = 'FRA' OR vuelo-destino = 'FRA' )
*        AND vuelo-precio <= 1000.

        DATA(codigo) = |{ vuelo-aerolinea }-{ vuelo-n_vuelo }|.

        out->write(
          |{ codigo } \| { to_lower( vuelo-destino ) } \| { strlen( codigo ) }|
        ).
*      ENDIF.

    ENDLOOP.

    out->write( |\n| ).
    out->write( '--- 1.4 OPCION 1 Resumen con funciones numéricas ---' ).

    DATA(precio_max1) = REDUCE f(
      INIT max = 0
      FOR ls_vuelo IN vuelos
      NEXT max = COND f(
        WHEN ls_vuelo-precio > max
        THEN ls_vuelo-precio
        ELSE max
      )
    ).

    DATA(precio_min1) = REDUCE f(
      INIT min = precio_max1
      FOR ls_vuelo IN vuelos
      NEXT min = COND f(
        WHEN ls_vuelo-precio < min
        THEN ls_vuelo-precio
        ELSE min
      )
    ).

    DATA(precio_total1) = REDUCE f(
      INIT total = 0
      FOR ls_vuelo IN vuelos
      NEXT total = total + ls_vuelo-precio
    ).

    DATA(precio_medio1) = round(
      val = precio_total1 / lines( vuelos )
      dec = 2
    ).

    DATA(total_plazas1) = REDUCE i(
      INIT sum = 0
      FOR ls_vuelo IN vuelos
      NEXT sum = sum + ls_vuelo-plazas_libres
    ).

    out->write(
      |Precio máximo: { precio_max1 DECIMALS = 2 } EUR\n|
      && |Precio mínimo: { precio_min1 DECIMALS = 2 } EUR\n|
      && |Precio total: { precio_total1 DECIMALS = 2 } EUR\n| "titulo informativo
      && |Precio medio: { precio_medio1 DECIMALS = 2 } EUR\n|
      && |Total plazas: { total_plazas1 }|
    ).

    out->write( |\n| ).
    out->write( '--- 1.4 OPCION 2 Resumen con funciones numéricas ---' ).

    DATA(precio_max2) = REDUCE f(
      INIT max = 0
      FOR ls_vuelo IN vuelos
      NEXT max = nmax( val1 = max val2 = ls_vuelo-precio )
    ).

    DATA(precio_min2) = REDUCE f(
      INIT min = precio_max2
      FOR ls_vuelo IN vuelos
      NEXT min = nmin( val1 = min val2 = ls_vuelo-precio )
    ).

    DATA(precio_total2) = REDUCE f(
      INIT total = 0
      FOR ls_vuelo IN vuelos
      NEXT total = total + ls_vuelo-precio
    ).

    DATA(precio_medio2) = round(
      val = precio_total2 / lines( vuelos )
      dec = 2
    ).

    DATA(total_plazas2) = REDUCE i(
      INIT sum = 0
      FOR ls_vuelo IN vuelos
      NEXT sum = sum + ls_vuelo-plazas_libres
    ).

    out->write(
      |Precio máximo: { precio_max2 DECIMALS = 2 } EUR\n|
      && |Precio mínimo: { precio_min2 DECIMALS = 2 } EUR\n|
      && |Precio total: { precio_total2 DECIMALS = 2 } EUR\n| "titulo informativo
      && |Precio medio: { precio_medio2 DECIMALS = 2 } EUR\n|
      && |Total plazas: { total_plazas2 }|
    ).

  ENDMETHOD.
ENDCLASS.
