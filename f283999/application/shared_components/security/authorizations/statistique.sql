prompt --application/shared_components/security/authorizations/statistique
begin
--   Manifest
--     SECURITY SCHEME: statistique
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.14'
,p_default_workspace_id=>28133602683525832957
,p_default_application_id=>283999
,p_default_id_offset=>0
,p_default_owner=>'WKSP_RELAINS'
);
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(80465570131588864180)
,p_name=>'statistique'
,p_scheme_type=>'NATIVE_IS_IN_GROUP'
,p_attribute_01=>'Prefet'
,p_attribute_02=>'A'
,p_version_scn=>15650448839953
,p_caching=>'BY_USER_BY_SESSION'
);
wwv_flow_imp.component_end;
end;
/
