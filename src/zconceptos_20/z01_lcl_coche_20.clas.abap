CLASS z01_lcl_coche_20 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    DATA color TYPE string.
    METHODS arrancar
      RETURNING VALUE(rv_mensaje) TYPE string.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS Z01_LCL_COCHE_20 IMPLEMENTATION.


  METHOD arrancar.
    "rv = return value"
*incluir comentario
    rv_mensaje = 'El coche arranca'.
  ENDMETHOD.
ENDCLASS.
