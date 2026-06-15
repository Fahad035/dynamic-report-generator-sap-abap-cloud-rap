CLASS zcl_dynamic_report DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

ENDCLASS.



CLASS zcl_dynamic_report IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    DATA:
      ls_request TYPE zdyn_rpt_req.

    DATA(lv_request_id) = 'REQ002'.

    SELECT SINGLE *
        FROM zdyn_rpt_req
        WHERE request_id = @lv_request_id
        INTO @ls_request.

    IF sy-subrc <> 0.

      out->write( 'Request not found' ).

      RETURN.

    ENDIF.

    out->write(
      |Report Name : { ls_request-report_name }|
    ).

    out->write(
      |Table Name : { ls_request-table_name }|
    ).

    out->write(
      |Fields : { ls_request-selected_fields }|
    ).

    DATA lt_requests TYPE TABLE OF zdyn_rpt_req.

    SELECT *
      FROM zdyn_rpt_req
      INTO TABLE @lt_requests.

    out->write(
      '===== REPORT OUTPUT ====='
    ).
    DATA ls_log TYPE zdyn_rpt_log.

    DATA lv_count TYPE i.

    SELECT COUNT(*)
       FROM zdyn_rpt_log
       INTO @lv_count.

    lv_count = lv_count + 1.

    ls_log-log_id = |LOG{ lv_count WIDTH = 3 PAD = '0' }|.

    ls_log-request_id = ls_request-request_id.

    ls_log-report_name = ls_request-report_name.

    ls_log-executed_by = 'ADMIN'.

    ls_log-execution_date =
        cl_abap_context_info=>get_system_date( ).

    ls_log-execution_status = 'SUCCESS'.

    INSERT zdyn_rpt_log FROM @ls_log.
    out->write( lt_requests ).

  ENDMETHOD.

ENDCLASS.