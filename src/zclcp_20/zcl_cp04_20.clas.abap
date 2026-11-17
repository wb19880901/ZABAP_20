CLASS zcl_cp04_20 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.

*----------------------------------------------------------------------*
* TAREA 4.1 - ANÁLISIS DEL MODELO DE DATOS LOCAL (ty_reserva)
*----------------------------------------------------------------------*
* 1. IDENTIFICACIÓN DE TIPOS GENÉRICOS (Built-in Types):
*    Actualmente, el 100% de los campos de la estructura local ty_reserva
*    utilizan tipos técnicos genéricos sin semántica de negocio:
*    - id_reserva (i)               : Entero genérico.
*    - aerolinea  (c LENGTH 2)      : Texto genérico de 2 caracteres.
*    - n_vuelo    (n LENGTH 4)      : Texto numérico genérico de 4 dígitos.
*    - pasajero   (string)          : Cadena dinámica sin longitud máxima.
*    - fecha      (d)               : Fecha técnica genérica (AAAAMMDD).
*    - precio     (p LENGTH 11 DEC 2): Decimal empaquetado genérico.
*    - estado     (c LENGTH 1)      : Carácter genérico de 1 posición.
*
* 2. NECESIDADES SEMÁNTICAS (Beneficios de usar Elementos de Datos DDIC):
*    - Etiquetas de campo (Field Labels): Todos los campos necesitan textos
*      cortos, medios y largos para cabeceras de informes y UI (Fiori).
*    - Ayudas de búsqueda (F4) y validación de valores:
*      * aerolinea: Requiere ayuda de búsqueda (F4) con códigos IATA válidos.
*      * estado   : Requiere restringir/documentar valores ('A'=Activa, 'C'=Cancelada).
*      * fecha    : Con tipo global DATS habilita selector de calendario en UI.
*    - Documentación (F1) y estandarización:
*      * id_reserva, n_vuelo, pasajero (acotado a CHAR 40) y precio (DEC 11,2)
*        ganan reutilización centralizada en clases, CDS Views y APIs.
*----------------------------------------------------------------------*

    " Se comentan ty_reserva y tt_reservas_tab (reemplazados por ZST_BOOKING_20 y ZTT_BOOKINGS_20) en CP04.

*    TYPES: BEGIN OF ty_reserva,
*             id_reserva TYPE i,
*             aerolinea  TYPE c LENGTH 2,
*             n_vuelo    TYPE n LENGTH 4,
*             pasajero   TYPE string,
*             fecha      TYPE d,
*             precio     TYPE p LENGTH 11 DECIMALS 2,
*             estado     TYPE c LENGTH 1,
*           END OF ty_reserva,
*           tt_reservas_tab TYPE SORTED TABLE OF ty_reserva WITH UNIQUE KEY id_reserva,

    TYPES ty_precio TYPE zde_flight_price_20.

ENDCLASS.



CLASS zcl_cp04_20 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA reserva TYPE zst_booking_20.

    DATA(reservas) = VALUE ztt_bookings_20(
      ( id_reserva = 1 aerolinea = 'LH' n_vuelo = '0400' pasajero = 'Ana García' fecha = '20260515' precio = '899.00' estado = 'A' )
      ( id_reserva = 2 aerolinea = 'IB' n_vuelo = '3740' pasajero = 'Carlos López' fecha = '20260515' precio = '120.00' estado = 'A' )
      ( id_reserva = 3 aerolinea = 'AA' n_vuelo = '0017' pasajero = 'John Smith' fecha = '20260520' precio = '450.50' estado = 'A' )
      ( id_reserva = 4 aerolinea = 'LH' n_vuelo = '0455' pasajero = 'María Pérez' fecha = '20260520' precio = '310.75' estado = 'A' )
      ( id_reserva = 5 aerolinea = 'IB' n_vuelo = '3740' pasajero = 'Pedro Ruiz' fecha = '20260515' precio = '120.00' estado = 'C' )
      ( id_reserva = 6 aerolinea = 'SQ' n_vuelo = '0026' pasajero = 'Lisa Tan' fecha = '20260601' precio = '1250.00' estado = 'A' )
      ( id_reserva = 7 aerolinea = 'LH' n_vuelo = '0400' pasajero = 'Hans Müller' fecha = '20260515' precio = '899.00' estado = 'A' )
      ( id_reserva = 8 aerolinea = 'AA' n_vuelo = '0064' pasajero = 'Sarah Jones' fecha = '20260525' precio = '510.00' estado = 'A' )
    ).
    out->write( reservas ).

    out->write( |\n| ).
    out->write( '--- 2.1 Altas de reservas ---' ).

    reservas = VALUE #( BASE reservas
      ( id_reserva = 9  aerolinea = 'IB' n_vuelo = '3950' pasajero = 'Elena Martín' fecha = '20260601' precio = '275.30' estado = 'A' )
      ( id_reserva = 10 aerolinea = 'LH' n_vuelo = '2030' pasajero = 'Franz Weber'  fecha = '20260610' precio = '95.00'  estado = 'A' )
    ).

    out->write( reservas ).

    out->write( |\n| ).
    out->write( '--- 2.2 Modificaciones ---' ).

    "Opción 1: FIELD-SYMBOL.
    DATA lt_modificados_1 TYPE ztt_bookings_20.

    READ TABLE reservas ASSIGNING FIELD-SYMBOL(<fs_res_3>) WITH TABLE KEY id_reserva = 3.
    IF sy-subrc = 0.
      <fs_res_3>-precio = '480.00'.
      INSERT <fs_res_3> INTO TABLE lt_modificados_1.
    ENDIF.

    LOOP AT reservas ASSIGNING FIELD-SYMBOL(<fs_reserva>) WHERE aerolinea = 'LH'.
      <fs_reserva>-precio = <fs_reserva>-precio * '0.90'.
      INSERT <fs_reserva> INTO TABLE lt_modificados_1.
    ENDLOOP.

    out->write( data = lt_modificados_1 name = 'Registros modificados (ID 3 y LH -10%)' ).

    out->write( |\n| ).
    out->write( '--- 2.3 CANCELACIONES Y BORRADOS ---' ).

    DATA(ls_mod_4) = VALUE zst_booking_20( id_reserva = 4 estado = 'C' ).
    MODIFY reservas FROM ls_mod_4 TRANSPORTING estado WHERE id_reserva = 4.

    DATA(lv_total_antes) = lines( reservas ).
    DELETE reservas WHERE estado = 'C'.
    DATA(lv_eliminados) = lv_total_antes - lines( reservas ).

    out->write( |Número de registros eliminados: { lv_eliminados }| ).
    out->write( data = reservas name = 'Tabla resultante tras eliminar canceladas' ).

*******   Tarea 2.4 – Búsquedas  *********
    out->write( '**** Tarea 2.4 – Búsquedas ****' ).
    out->write( ` ` ).

    READ TABLE reservas WITH KEY pasajero = 'Lisa Tan' ASSIGNING FIELD-SYMBOL(<reserva_lisa>).
    IF sy-subrc = 0.
      out->write( |Existe: reserva para { <reserva_lisa>-pasajero }| ).
    ELSE.
      out->write( 'No existe ninguna reserva para Lisa Tan' ).
    ENDIF.

    out->write( ` ` ).
    out->write( '---- Reserva con ID 6 ----' ).
    READ TABLE reservas WITH TABLE KEY id_reserva = 6 REFERENCE INTO DATA(ref_reserva_2).
    IF sy-subrc = 0.
      out->write( ref_reserva_2->* ).
    ENDIF.

    DATA(pasajero_1) = reservas[ id_reserva = 1 ]-pasajero.

    out->write( ` ` ).
    out->write( name = '---- Reserva con ID 1 ----'
                data = pasajero_1 ).
    out->write( ` ` ).

*******   Tarea 2.5 – Agrupación y agregados  *******
    out->write( '**** Tarea 2.5 – Agrupación y agregados ****' ).
    out->write( ` ` ).
    out->write( '---- Totales por aerolínea (reservas activas) ----' ).

    " Opción 1: VALUE, GROUP BY y REDUCE.
    DATA(lt_informe_1) = VALUE string_table(
      FOR GROUPS grupo OF ls_res IN reservas
      WHERE ( estado = 'A' )
      GROUP BY ls_res-precio
      ( REDUCE string(
          INIT texto TYPE string
               total = CONV ty_precio( 0 )
               num   = 0
          FOR miembro IN GROUP grupo
          NEXT total += miembro-precio
               num   += 1
               texto  = |Aerolínea { grupo }: { num } reservas, total { total }, medio { CONV zst_booking_20-precio( total / num ) }| ) ) ).

    " Tipo auxiliar estrictamente local (solo tiene sentido dentro de este cálculo)
    TYPES: BEGIN OF ty_acum,
             num   TYPE i,
             total TYPE ty_precio,
           END OF ty_acum.

    DATA(ls_global_1) = REDUCE ty_acum(
      INIT acc = VALUE ty_acum( )
      FOR ls_r IN reservas WHERE ( estado = 'A' )
      NEXT acc-num   += 1
           acc-total += ls_r-precio ).

    DATA(lv_medio_global_1) = COND ty_precio( WHEN ls_global_1-num > 0
                                              THEN ls_global_1-total / ls_global_1-num
                                              ELSE 0 ).

    APPEND |------------------------------------------------------------| TO lt_informe_1.
    APPEND |TOTAL ACTIVAS: { ls_global_1-num } reservas, total { ls_global_1-total }, medio { lv_medio_global_1 }| TO lt_informe_1.

    out->write( lt_informe_1 ).

*    out->write( ` ` ).
*    out->write( '---- Opción 2: GROUP BY y LOOP AT GROUP ----' ).
*
*    " Opción 2: GROUP BY y LOOP AT GROUP.
*
*    DATA(lv_num_global)   = 0.
*    DATA(lv_total_global) = CONV ty_precio( 0 ).
*
*    LOOP AT reservas INTO DATA(ls_reserva_grp)
*         WHERE estado = 'A'
*         GROUP BY ls_reserva_grp-aerolinea INTO DATA(lv_aerolinea).
*
*      DATA(lv_num_reservas) = 0.
*      DATA(lv_precio_total) = CONV ty_precio( 0 ).
*
*      LOOP AT GROUP lv_aerolinea INTO DATA(ls_miembro).
*        lv_num_reservas += 1.
*        lv_precio_total += ls_miembro-precio.
*     ENDLOOP.
*
*      DATA(lv_precio_medio) = CONV ty_precio( lv_precio_total / lv_num_reservas ).
*
*      out->write( |Aerolínea { lv_aerolinea }: { lv_num_reservas } reservas, total { lv_precio_total }, medio { lv_precio_medio }| ).
*
*      lv_num_global   += lv_num_reservas.
*      lv_total_global += lv_precio_total.
*
*    ENDLOOP.
*
*    DATA(lv_medio_global_2) = COND ty_precio( WHEN lv_num_global > 0
*                                              THEN lv_total_global / lv_num_global
*                                              ELSE 0 ).
*
*    out->write( '------------------------------------------------------------' ).
*    out->write( |TOTAL ACTIVAS: { lv_num_global } reservas, total { lv_total_global }, medio { lv_medio_global_2 }| ).

  ENDMETHOD.
ENDCLASS.

*----------------------------------------------------------------------*
* TAREA 4.6 - REFLEXIÓN: TIPOS DEL DICCIONARIO VS TIPOS LOCALES
*----------------------------------------------------------------------*
* 1. Ventajas de tipos del diccionario frente a tipos locales:
*    - Reutilización en clases, CDS views, APIs y otros objetos.
*    - Semántica de negocio: etiquetas, descripciones y documentación.
*    - Mantenimiento centralizado de tipos y longitudes.
*
* 2. Escenarios para mantener TYPES locales:
*    - Estructuras o acumuladores auxiliares internos (p. ej. ty_acum)
*      sin valor de reutilización fuera del método/clase.
*
* 3. Elementos de datos y dominios en ABAP clásico:
*    - El dominio aporta propiedades técnicas (tipo, longitud, decimales,
*      valores fijos); el elemento de datos aporta semántica (etiquetas,
*      documentación, ayuda de búsqueda) y referencia al dominio.
*
* 4. Distinción en ABAP Cloud:
*    - Se mantiene la idea de separar semántica (Data Element) y técnica,
*      pero en ABAP Cloud se suele definir el Data Element directamente
*      sobre Predefined Types del diccionario sin crear dominios ad-hoc.
*----------------------------------------------------------------------*
