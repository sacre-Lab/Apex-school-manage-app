prompt --application/pages/page_groups
begin
--   Manifest
--     PAGE GROUPS: 283999
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.14'
,p_default_workspace_id=>28133602683525832957
,p_default_application_id=>283999
,p_default_id_offset=>0
,p_default_owner=>'WKSP_RELAINS'
);
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(41058782444983252441)
,p_group_name=>'Administration'
);
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(41059224370800254435)
,p_group_name=>'User Settings'
);
wwv_flow_imp.component_end;
end;
/
