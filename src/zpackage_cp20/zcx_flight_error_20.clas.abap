CLASS zcx_flight_error_20 DEFINITION
  PUBLIC
  INHERITING FROM cx_static_check
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_t100_message.
    INTERFACES if_t100_dyn_msg.

    " Atributo requerido para almacenar el mensaje de error
    DATA mv_error_message TYPE string READ-ONLY.


METHODS constructor
  IMPORTING
    textid LIKE if_t100_message=>t100key OPTIONAL
    previous LIKE previous OPTIONAL
    iv_error_message TYPE STRING OPTIONAL.

    " Sobrescribimos get_text para devolver directamente nuestro mensaje (Es opcional)
    METHODS get_text REDEFINITION.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCX_FLIGHT_ERROR_20 IMPLEMENTATION.


  METHOD constructor ##ADT_SUPPRESS_GENERATION.

    super->constructor( previous = previous ).

    me->mv_error_message = iv_error_message.

    CLEAR me->textid.
    IF textid IS INITIAL.
      if_t100_message~t100key = if_t100_message=>default_textid.
    ELSE.
      if_t100_message~t100key = textid.
    ENDIF.

  ENDMETHOD.


  METHOD get_text.
    result = mv_error_message.
  ENDMETHOD.
ENDCLASS.
