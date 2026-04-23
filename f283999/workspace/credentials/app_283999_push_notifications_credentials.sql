prompt --workspace/credentials/app_283999_push_notifications_credentials
begin
--   Manifest
--     CREDENTIAL: App 283999 Push Notifications Credentials
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.14'
,p_default_workspace_id=>28133602683525832957
,p_default_application_id=>283999
,p_default_id_offset=>0
,p_default_owner=>'WKSP_RELAINS'
);
wwv_imp_workspace.create_credential(
 p_id=>wwv_flow_imp.id(41059231563574254442)
,p_name=>'App 283999 Push Notifications Credentials'
,p_static_id=>'App_283999_Push_Notifications_Credentials'
,p_authentication_type=>'KEY_PAIR'
,p_prompt_on_install=>false
);
wwv_flow_imp.component_end;
end;
/
