CLASS zcx_0020_no_agency DEFINITION

  PUBLIC

  INHERITING FROM cx_static_check

  FINAL

  CREATE PUBLIC .



  PUBLIC SECTION.



    INTERFACES if_t100_message .

    INTERFACES if_t100_dyn_msg .

    DATA agency_id TYPE /dmo/agency_id READ-ONLY.

    METHODS constructor

      IMPORTING

        !textid   LIKE if_t100_message=>t100key OPTIONAL

        !previous LIKE previous OPTIONAL

        agency_id TYPE /dmo/agency_id OPTIONAL .



    CONSTANTS:

      BEGIN OF lcx_no_agency,

        msgid TYPE symsgid VALUE 'ZC_ABAPD',

        msgno TYPE symsgno VALUE '002',

        attr1 TYPE scx_attrname VALUE 'agency_id',

        attr2 TYPE scx_attrname VALUE 'attr2',

        attr3 TYPE scx_attrname VALUE 'attr3',

        attr4 TYPE scx_attrname VALUE 'attr4',

      END OF lcx_no_agency.



  PROTECTED SECTION.

  PRIVATE SECTION.

ENDCLASS.







CLASS zcx_0020_no_agency IMPLEMENTATION.





  METHOD constructor ##ADT_SUPPRESS_GENERATION.

    super->constructor(

    previous = previous

    ).



    me->agency_id = agency_id.



    CLEAR me->textid.

    IF textid IS INITIAL.

      if_t100_message~t100key = if_t100_message=>default_textid.

    ELSE.

      if_t100_message~t100key = textid.

    ENDIF.



  ENDMETHOD.

ENDCLASS.
