CLASS zcl_0020_connections DEFINITION

  PUBLIC

  CREATE PUBLIC.



  PUBLIC SECTION.

    METHODS get_connections

      IMPORTING i_departure          TYPE /dmo/airport_from_id

      RETURNING VALUE(r_connections) TYPE zcert_connections.



  PROTECTED SECTION.

  PRIVATE SECTION.

ENDCLASS.



CLASS zcl_0020_connections IMPLEMENTATION.



METHOD get_connections.

 "Vuelos directos

  SELECT FROM /dmo/connection AS direct

    FIELDS direct~carrier_id        AS carrier_id,

           direct~airport_from_id   AS airport_from_id,

           direct~airport_to_id     AS airport_to_id,

           CAST( '-' AS CHAR( 3 ) ) AS airport_via_id

    WHERE  direct~airport_from_id = @i_departure



  UNION ALL

"Vuelos indirectos con escala

  SELECT FROM /dmo/connection AS outbound

    INNER JOIN /dmo/connection AS onward

      ON  outbound~carrier_id    = onward~carrier_id

      AND outbound~airport_to_id = onward~airport_from_id

    FIELDS outbound~carrier_id      AS carrier_id,

           outbound~airport_from_id AS airport_from_id,

           onward~airport_to_id     AS airport_to_id,

           outbound~airport_to_id   AS airport_via_id

    WHERE  outbound~airport_from_id = @i_departure

      AND  onward~airport_to_id    <> @i_departure



  INTO TABLE @r_connections.



ENDMETHOD.

ENDCLASS.
