prompt --application/shared_components/logic/application_settings
begin
--   Manifest
--     APPLICATION SETTINGS: 283999
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.14'
,p_default_workspace_id=>28133602683525832957
,p_default_application_id=>283999
,p_default_id_offset=>0
,p_default_owner=>'WKSP_RELAINS'
);
wwv_flow_imp_shared.create_app_setting(
 p_id=>wwv_flow_imp.id(41058781811442252440)
,p_name=>'FEEDBACK_ATTACHMENTS_YN'
,p_value=>'Y'
,p_is_required=>'N'
,p_valid_values=>'Y, N'
,p_on_upgrade_keep_value=>true
,p_required_patch=>wwv_flow_imp.id(41058778110342252435)
,p_version_scn=>15623501220592
);
wwv_flow_imp_shared.create_app_setting(
 p_id=>wwv_flow_imp.id(41058782157198252441)
,p_name=>'ACCESS_CONTROL_SCOPE'
,p_value=>'ACL_ONLY'
,p_is_required=>'N'
,p_valid_values=>'ACL_ONLY, ALL_USERS'
,p_on_upgrade_keep_value=>true
,p_required_patch=>wwv_flow_imp.id(41058777921554252435)
,p_comments=>'The default access level given to authenticated users who are not in the access control list'
,p_version_scn=>15623501220625
);
wwv_flow_imp.component_end;
end;
/
