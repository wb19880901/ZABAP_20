CLASS lhc_zr_z1020travel DEFINITION



INHERITING FROM cl_abap_behavior_handler.



  PRIVATE SECTION.



    METHODS:



      get_global_authorizations



        FOR GLOBAL AUTHORIZATION



        IMPORTING



        REQUEST requested_authorizations FOR ZrZ1020travel



        RESULT result,



      setInitialStatus



        FOR DETERMINE ON SAVE



        IMPORTING keys



                    FOR ZrZ1020travel~setInitialStatus.



ENDCLASS.





CLASS lhc_zr_z1020travel IMPLEMENTATION.



  METHOD get_global_authorizations.



  ENDMETHOD.





  METHOD setInitialStatus.



    MODIFY ENTITIES OF zr_z1020travel IN LOCAL MODE



    ENTITY ZrZ1020travel



    UPDATE FIELDS ( Status )



    WITH VALUE #(



    FOR key IN keys



    (



    %tky = key-%tky



    Status = 'N'



    )



    ).



  ENDMETHOD.



ENDCLASS.
