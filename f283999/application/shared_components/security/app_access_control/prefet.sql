prompt --application/shared_components/security/app_access_control/prefet
begin
--   Manifest
--     ACL ROLE: Prefet
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.14'
,p_default_workspace_id=>28133602683525832957
,p_default_application_id=>283999
,p_default_id_offset=>0
,p_default_owner=>'WKSP_RELAINS'
);
wwv_flow_imp_shared.create_acl_role(
 p_id=>wwv_flow_imp.id(80462265634181448226)
,p_static_id=>'PREFET'
,p_name=>'Prefet'
,p_description=>unistr('il consiste \00E0 effectuer tous les r\00F4les')
,p_version_scn=>15650444183922
);
wwv_flow_imp.component_end;
end;
/
