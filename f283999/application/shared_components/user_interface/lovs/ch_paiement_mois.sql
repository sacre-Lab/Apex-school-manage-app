prompt --application/shared_components/user_interface/lovs/ch_paiement_mois
begin
--   Manifest
--     CH_PAIEMENT.MOIS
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
 p_id=>wwv_flow_imp.id(65115561623954110261)
,p_lov_name=>'CH_PAIEMENT.MOIS'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'CH_PAIEMENT'
,p_return_column_name=>'ID'
,p_display_column_name=>'MOIS'
,p_default_sort_column_name=>'MOIS'
,p_default_sort_direction=>'ASC'
,p_version_scn=>15639669888966
);
wwv_flow_imp.component_end;
end;
/
