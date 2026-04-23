prompt --application/shared_components/security/app_access_control/caissier
begin
--   Manifest
--     ACL ROLE: caissier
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
 p_id=>wwv_flow_imp.id(80461391722825747555)
,p_static_id=>'CAISSIER'
,p_name=>'caissier'
,p_description=>unistr('le role qui consiste \00E0 effectuer les paiements des \00E9l\00E8ves')
,p_version_scn=>15650442429794
);
wwv_flow_imp.component_end;
end;
/
