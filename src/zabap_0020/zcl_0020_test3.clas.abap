CLASS zcl_0020_test3 DEFINITION

  PUBLIC

  FINAL

  CREATE PUBLIC .



  PUBLIC SECTION.



    INTERFACES if_oo_adt_classrun .

  PROTECTED SECTION.

  PRIVATE SECTION.

ENDCLASS.







CLASS zcl_0020_test3 IMPLEMENTATION.







  METHOD if_oo_adt_classrun~main.





    TRY.

        DATA(lo_flight) = NEW zcl_0020_flight(

          i_carrier_id    = 'XX'

          i_connection_id = 58

          i_plane_type    = 'xxx' ).

        out->write( lo_flight ).

      CATCH zcx_c_abapd_no_connection.

        out->write( 'No flight found' ).

    ENDTRY.



    TRY.

        lo_flight = NEW zcl_0020_flight(

            i_carrier_id    = 'LH'

            i_connection_id = 400

            i_plane_type    = 'A320-200' ).



        out->write( |Carrier: { lo_flight->carrier_id }, Connection: { lo_flight->connection_id }, From: { lo_flight->airport_from }, To: { lo_flight->airport_to }| ).

      CATCH zcx_c_abapd_no_connection.

        out->write( 'No such flight found' ).

    ENDTRY.



    TRY.

        DATA(lo_flight_passenger) = NEW zcl_0020_passenger_flight(

          i_carrier_id    = 'UA'

          i_connection_id = 58

          i_plane_type    = '747-400XX' ).

        out->write( lo_flight_passenger ).

      CATCH zcx_c_abapd_no_connection.

        out->write( 'No flight found' ).

    ENDTRY.



    TRY.

        lo_flight_passenger = NEW zcl_0020_passenger_flight(

          i_carrier_id    = 'UA'

          i_connection_id = 58

          i_plane_type    = '747-400' ).

        out->write( lo_flight_passenger ).

      CATCH zcx_c_abapd_no_connection.

        out->write( 'No flight found' ).

    ENDTRY.



    TRY.

        DATA(lo_flight_boeing) = NEW zcl_0020_flight(

            i_carrier_id    = 'LH'

            i_connection_id = 400

            i_plane_type    = '737-800' ).

        out->write( lo_flight_boeing ).

      CATCH zcx_c_abapd_no_connection.

        out->write( 'No such flight found (737-800)' ).

    ENDTRY.



  ENDMETHOD.



ENDCLASS.
