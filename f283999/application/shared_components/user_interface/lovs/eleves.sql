prompt --application/shared_components/user_interface/lovs/eleves
begin
--   Manifest
--     ELEVES
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.14'
,p_default_workspace_id=>28133602683525832957
,p_default_application_id=>283999
,p_default_id_offset=>0
,p_default_owner=>'WKSP_RELAINS'
);
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(41312711764429511777)
,p_lov_name=>'ELEVES'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'CH_ELEVES'
,p_return_column_name=>'ID'
,p_display_column_name=>'ID'
,p_default_sort_column_name=>'ID'
,p_default_sort_direction=>'ASC'
,p_version_scn=>15623620240409
);
wwv_flow_imp.component_end;
end;
/
