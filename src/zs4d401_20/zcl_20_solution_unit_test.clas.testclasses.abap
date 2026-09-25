*"* use this source file for your ABAP unit test classes

CLASS ltcl_find_flights DEFINITION FINAL FOR TESTING
  DURATION SHORT
  RISK LEVEL HARMLESS.

  PRIVATE SECTION.
    METHODS:
      test_find_cargo_flight FOR TESTING RAISING cx_static_check.
ENDCLASS.


CLASS ltcl_find_flights IMPLEMENTATION.

  METHOD test_find_cargo_flight.

    SELECT SINGLE
      FROM /lrn/cargoflight
      FIELDS carrier_id, connection_id, flight_date,
             airport_from_id, airport_to_id
      WHERE maximum_load - actual_load >= 1
      INTO @DATA(some_flight_data).

    IF sy-subrc <> 0.
      cl_abap_unit_assert=>fail( `No suitable data in table /LRN/CARGOFLIGHT` ).
    ENDIF.

    DATA(the_carrier) = NEW lcl_carrier( i_carrier_id =
                                       some_flight_data-carrier_id ).

  ENDMETHOD.

ENDCLASS.

