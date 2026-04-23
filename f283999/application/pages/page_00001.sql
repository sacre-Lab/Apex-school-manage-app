prompt --application/pages/page_00001
begin
--   Manifest
--     PAGE: 00001
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2024.11.30'
,p_release=>'24.2.14'
,p_default_workspace_id=>28133602683525832957
,p_default_application_id=>283999
,p_default_id_offset=>0
,p_default_owner=>'WKSP_RELAINS'
);
wwv_flow_imp_page.create_page(
 p_id=>1
,p_name=>'SCOOLApp'
,p_alias=>'ACCUEIL'
,p_step_title=>'SCOOLApp'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>wwv_flow_imp.id(77023166600901319394)
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'13'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(75894841571736339724)
,p_name=>unistr('Nombre d''\00E9l\00E8ves par section')
,p_template=>4072358936313175081
,p_display_sequence=>30
,p_region_css_classes=>'width="230"'
,p_icon_css_classes=>'fa-apex'
,p_region_template_options=>'#DEFAULT#:t-Region--showIcon:i-h320:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--stretch:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_new_grid_row=>false
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT s.section_nom     AS "Section",',
unistr('       COUNT(e.id) AS "Nombre d''\00E9l\00E8ves"'),
'FROM   ch_section s',
'       LEFT JOIN ch_eleves e',
'       ON s.id = e.section_id',
'GROUP BY s.section_nom',
'ORDER BY s.section_nom;',
''))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2538654340625403440
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(75894841862765339727)
,p_query_column_id=>1
,p_column_alias=>'Section'
,p_column_display_sequence=>10
,p_column_heading=>'Section'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(75894841772345339726)
,p_query_column_id=>2
,p_column_alias=>unistr('Nombre d''\00E9l\00E8ves')
,p_column_display_sequence=>20
,p_column_heading=>unistr('Nombre D&#x27;\00E9l\00E8ves')
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(75894841923324339728)
,p_name=>unistr('Nombre d''\00E9l\00E8ves par classe')
,p_template=>4072358936313175081
,p_display_sequence=>40
,p_region_template_options=>'#DEFAULT#:i-h320:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT c.classe_nom AS Classe,',
'       COUNT(e.id)  AS Nombre',
'FROM   ch_classe c',
'       LEFT JOIN ch_eleves e',
'              ON c.id = e.classe_id',
'GROUP BY c.classe_nom',
'ORDER BY c.classe_nom;',
''))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2538654340625403440
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(75894842213936339731)
,p_query_column_id=>1
,p_column_alias=>'CLASSE'
,p_column_display_sequence=>10
,p_column_heading=>'Classe'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(75894842351487339732)
,p_query_column_id=>2
,p_column_alias=>'NOMBRE'
,p_column_display_sequence=>20
,p_column_heading=>'Nombre'
,p_column_alignment=>'RIGHT'
,p_heading_alignment=>'RIGHT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(75894842480282339733)
,p_plug_name=>unistr('Nombre total d''\00E9l\00E8ves')
,p_icon_css_classes=>'fa-users-alt'
,p_region_template_options=>'#DEFAULT#:t-CardsRegion--hideHeader js-addHiddenHeadingRoleDesc:t-CardsRegion--styleB'
,p_plug_template=>2072724515482255512
,p_plug_display_sequence=>20
,p_plug_new_grid_row=>false
,p_plug_item_display_point=>'BELOW'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
unistr('SELECT ''Total \00C9l\00E8ves'' AS title,'),
'       COUNT(*) AS subtitle,',
'       ''fa-users'' AS icon_css_classes,',
'       ''u-color-44'' AS card_color',
'FROM ch_eleves',
'UNION ALL',
unistr('SELECT ''Gar\00E7ons'' AS title,'),
'       COUNT(*) AS subtitle,',
'       ''fa-male'' AS icon_css_classes,',
'       ''u-color-33'' AS card_color',
'FROM ch_eleves',
'WHERE genre = ''M''',
'UNION ALL',
'SELECT ''Filles'' AS title,',
'       COUNT(*) AS subtitle,',
'       ''fa-female'' AS icon_css_classes,',
'       ''u-color-14'' AS card_color',
'FROM ch_eleves',
'WHERE genre = ''F'';',
'',
''))
,p_lazy_loading=>false
,p_plug_source_type=>'NATIVE_CARDS'
,p_plug_query_num_rows_type=>'SCROLL'
,p_show_total_row_count=>false
,p_landmark_type=>'banner'
);
wwv_flow_imp_page.create_card(
 p_id=>wwv_flow_imp.id(75894843879837339747)
,p_region_id=>wwv_flow_imp.id(75894842480282339733)
,p_layout_type=>'GRID'
,p_grid_column_count=>3
,p_title_adv_formatting=>false
,p_title_column_name=>'TITLE'
,p_sub_title_adv_formatting=>false
,p_sub_title_column_name=>'SUBTITLE'
,p_body_adv_formatting=>false
,p_second_body_adv_formatting=>false
,p_icon_source_type=>'STATIC_CLASS'
,p_icon_css_classes=>'fa-universal-access'
,p_icon_position=>'START'
,p_badge_column_name=>'ICON_CSS_CLASSES'
,p_media_adv_formatting=>false
);
wwv_flow_imp.component_end;
end;
/
