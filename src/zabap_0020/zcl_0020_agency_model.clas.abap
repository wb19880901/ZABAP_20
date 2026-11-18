CLASS zcl_0020_agency_model DEFINITION
  PUBLIC
  CREATE PUBLIC.

  PUBLIC SECTION.
    TYPES st_agency TYPE /dmo/agency.

    METHODS get_agency
      IMPORTING i_agency_id     TYPE /dmo/agency_id
      RETURNING VALUE(r_agency) TYPE st_agency
      RAISING
        zcx_0020_no_agency.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.

CLASS zcl_0020_agency_model IMPLEMENTATION.
  METHOD get_agency.

    SELECT SINGLE FROM /dmo/agency
      FIELDS *
      WHERE agency_id = @i_agency_id
      INTO CORRESPONDING FIELDS OF @r_agency.

      IF sy-subrc <> 0.

      RAISE EXCEPTION TYPE zcx_0020_no_agency

        EXPORTING

          textid    = zcx_0020_no_agency=>lcx_no_agency

          agency_id = i_agency_id.

    ENDIF.

  ENDMETHOD.
ENDCLASS.
