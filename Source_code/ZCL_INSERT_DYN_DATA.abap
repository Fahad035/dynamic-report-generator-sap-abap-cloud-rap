CLASS zcl_insert_dyn_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

ENDCLASS.



CLASS zcl_insert_dyn_data IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    DATA lt_requests TYPE STANDARD TABLE OF zdyn_rpt_req.

    lt_requests = VALUE #(

      ( request_id = 'REQ001'
        report_name = 'Airline Master Report'
        table_name = 'SCARR'
        selected_fields = 'CARRID,CARRNAME,CURRCODE'
        created_by = 'ADMIN'
        created_on = cl_abap_context_info=>get_system_date( )
        status = 'ACTIVE' )

      ( request_id = 'REQ002'
        report_name = 'Flight Route Report'
        table_name = 'SPFLI'
        selected_fields = 'CARRID,CONNID,CITYFROM,CITYTO'
        created_by = 'ADMIN'
        created_on = cl_abap_context_info=>get_system_date( )
        status = 'ACTIVE' )

      ( request_id = 'REQ003'
        report_name = 'Flight Price Report'
        table_name = 'SFLIGHT'
        selected_fields = 'CARRID,CONNID,FLDATE,PRICE'
        created_by = 'ADMIN'
        created_on = cl_abap_context_info=>get_system_date( )
        status = 'ACTIVE' )

      ( request_id = 'REQ004'
        report_name = 'Booking Report'
        table_name = 'SBOOK'
        selected_fields = 'BOOKID,CUSTOMID'
        created_by = 'ADMIN'
        created_on = cl_abap_context_info=>get_system_date( )
        status = 'ACTIVE' )

      ( request_id = 'REQ005'
        report_name = 'Customer Report'
        table_name = 'SCUSTOM'
        selected_fields = 'ID,NAME,CITY,COUNTRY'
        created_by = 'ADMIN'
        created_on = cl_abap_context_info=>get_system_date( )
        status = 'ACTIVE' )

      ( request_id = 'REQ006'
        report_name = 'Business Partner Report'
        table_name = 'SNWD_BPA'
        selected_fields = 'BP_ID,COMPANY_NAME,CITY'
        created_by = 'ADMIN'
        created_on = cl_abap_context_info=>get_system_date( )
        status = 'DRAFT' )

      ( request_id = 'REQ007'
        report_name = 'Sales Order Report'
        table_name = 'SNWD_SO'
        selected_fields = 'SO_ID,GROSS_AMOUNT'
        created_by = 'ADMIN'
        created_on = cl_abap_context_info=>get_system_date( )
        status = 'ACTIVE' )

      ( request_id = 'REQ008'
        report_name = 'Product Report'
        table_name = 'SNWD_PD'
        selected_fields = 'PRODUCT_ID,NAME,CATEGORY'
        created_by = 'ADMIN'
        created_on = cl_abap_context_info=>get_system_date( )
        status = 'ACTIVE' )

    ).

    INSERT zdyn_rpt_req FROM TABLE @lt_requests.

    COMMIT WORK.

    out->write(
      |{ lines( lt_requests ) } records inserted successfully|
    ).

  ENDMETHOD.

ENDCLASS.