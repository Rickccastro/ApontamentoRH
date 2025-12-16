*&---------------------------------------------------------------------*
*& Report ZRICK_PROPOSTA_SOLUCAO_2
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zrick_proposta_solucao_2.



*1.. Create object reference for ALV with IDA
*...  based on CDS View
* ZC_RH_APONTAMENTOS
DATA(lo_alv_display) = cl_salv_gui_table_ida=>create_for_cds_view( 'ZC_RH_APONTAMENTOS' ).


*2 - Sort

 DATA(lt_sort_order) = VALUE if_salv_gui_types_ida=>yt_sort_rule(
                ( field_name = 'NOMECOMPLETO' is_grouped = abap_true )
*               ( field_name = 'YEARMONTH' is_grouped = abap_true )
             ).

     lo_alv_display->default_layout( )->set_sort_order( lt_sort_order ).

*3.. Create Aggregation rule
DATA: ls_aggr_rule  TYPE if_salv_gui_types_ida=>ys_aggregation_rule,
      lt_aggr_rules TYPE if_salv_gui_types_ida=>yt_aggregation_rule.

ls_aggr_rule-field_name = 'HORASTOTAIS'.
ls_aggr_rule-function   = if_salv_service_types=>cs_function_code-sum.
APPEND ls_aggr_rule TO lt_aggr_rules.

CLEAR ls_aggr_rule.

*ls_aggr_rule-field_name = 'HORASNORMAIS'.
*ls_aggr_rule-function   = if_salv_service_types=>cs_function_code-sum.
*APPEND ls_aggr_rule TO lt_aggr_rules.
*CLEAR ls_aggr_rule.
*
*ls_aggr_rule-field_name = 'HORASEXTRAS'.
*ls_aggr_rule-function   = if_salv_service_types=>cs_function_code-sum.
*APPEND ls_aggr_rule TO lt_aggr_rules.
*CLEAR ls_aggr_rule.

lo_alv_display->default_layout( )->set_aggregations( lt_aggr_rules ).

*3... Display ALV
  lo_alv_display->fullscreen( )->display( ).
