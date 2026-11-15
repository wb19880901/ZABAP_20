CLASS zcl_car_factory_20_test DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    " --------------------------------------------------
    " 1. Parte estática (pertenece a la clase/fábrica)
    " --------------------------------------------------
    CLASS-DATA gv_total_cars TYPE i.

    " Método estático: devuelve la cadena del informe global
    CLASS-METHODS get_factory_report
      RETURNING VALUE(rv_report) TYPE string.

    " --------------------------------------------------
    " 2. Parte de instancia (pertenece a cada coche)
    " --------------------------------------------------
    DATA: gv_current_speed TYPE i,
          gv_car_name      TYPE string.

    METHODS constructor IMPORTING iv_name TYPE string DEFAULT 'Coche Estándar'.
    METHODS accelerate IMPORTING iv_speed_up TYPE i.

    " Método de instancia: devuelve la cadena de información del coche
    METHODS display_car_info
      RETURNING VALUE(rv_info) TYPE string.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_CAR_FACTORY_20_TEST IMPLEMENTATION.


  METHOD constructor.
    gv_car_name = iv_name.
    gv_total_cars = gv_total_cars + 1. " Se incrementa secuencialmente al crear cada objeto
  ENDMETHOD.


  METHOD get_factory_report.
    rv_report = |--- [Informe global de la fábrica] --- Producción total: { gv_total_cars } vehículos|.
  ENDMETHOD.


  METHOD accelerate.
    gv_current_speed = gv_current_speed + iv_speed_up.
  ENDMETHOD.


  METHOD display_car_info.
    rv_info = |Vehículo: { gv_car_name } - Velocidad actual: { gv_current_speed } km/h|.
  ENDMETHOD.


  METHOD if_oo_adt_classrun~main.

    " Reiniciamos el contador a 0 al comenzar la ejecución para evitar acumulaciones de pruebas anteriores
    zcl_car_factory_20_test=>gv_total_cars = 0.

    " 1. Llamar al método estático antes de crear objetos (debe mostrar 0)
    out->write( zcl_car_factory_20_test=>get_factory_report( ) ).

    " 2. Crear el primer coche: Porsche (El constructor sumará 1 -> Total: 1)
    DATA(ao_porsche) = NEW zcl_car_factory_20_test( iv_name = 'Coche Porsche' ).
    ao_porsche->accelerate( 120 ).

    " 3. Crear el segundo coche: Xiaomi (El constructor sumará 1 -> Total: 2)
    DATA(ao_xiaomi) = NEW zcl_car_factory_20_test( iv_name = 'Coche Xiaomi' ).
    ao_xiaomi->accelerate( 80 ).

    " 4. Mostrar el estado de cada coche usando out->write
    out->write( ao_porsche->display_car_info( ) ).
    out->write( ao_xiaomi->display_car_info( ) ).

    " 5. Mostrar el estado global final de la fábrica (Debe mostrar 2)
    out->write( zcl_car_factory_20_test=>get_factory_report( ) ).

  ENDMETHOD.
ENDCLASS.
