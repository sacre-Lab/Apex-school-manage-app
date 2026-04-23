prompt --application/shared_components/user_interface/lovs/ch_frais_type_de_frais
begin
--   Manifest
--     CH_FRAIS.TYPE_DE_FRAIS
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
 p_id=>wwv_flow_imp.id(41510436022278535651)
,p_lov_name=>'CH_FRAIS.TYPE_DE_FRAIS'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'CH_FRAIS'
,p_return_column_name=>'ID'
,p_display_column_name=>'TYPE_DE_FRAIS'
,p_group_sort_direction=>'ASC'
,p_default_sort_column_name=>'TYPE_DE_FRAIS'
,p_default_sort_direction=>'ASC'
,p_version_scn=>15649653614537
);
wwv_flow_imp.component_end;
end;
/
