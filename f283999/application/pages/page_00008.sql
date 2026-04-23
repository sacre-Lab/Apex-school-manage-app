prompt --application/pages/page_00008
begin
--   Manifest
--     PAGE: 00008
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
 p_id=>8
,p_name=>'apercu recu'
,p_alias=>'APERCU-RECU'
,p_page_mode=>'MODAL'
,p_step_title=>'apercu recu'
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'10'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(42052537327730536648)
,p_plug_name=>'DB RECING'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>4072358936313175081
,p_plug_display_sequence=>10
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    SECTION NUMBER;',
'    NOM_ETUDIANT VARCHAR2(30);',
'    POST_NOM VARCHAR2(30);',
'    CLASSE_ID NUMBER;',
'    DATE_RECU VARCHAR2(30);',
'    MOIS VARCHAR2(30);',
'    TRANCHE VARCHAR2(30);',
'    MONTANT NUMBER;',
'    TYPE_FRAIS NUMBER; ',
'begin',
'    htp.p(''',
'     <style>',
'        body {',
'            font-family: Arial, sans-serif;',
'            margin: 20px;',
'            padding: 20px;',
'            max-width: 800px;',
'            margin: auto;',
'            backgroung-color: #FFFFFF; ',
'        }',
'',
'        .invoice-header {',
'            text-align: center;',
'            margin-bottom: 30px;',
'        }',
'',
'        .invoice-details {',
'            margin-bottom: 20px;',
'        }',
'',
'        .total {',
'            text-align: right;',
'            font-weight: bold;',
'        }',
'',
'        .print-button {',
'            background-color: #007BFF;',
'            color: white;',
'            border: none;',
'            padding: 10px 20px;',
'            cursor: pointer;',
'            font-size: 16px;',
'            margin-top: 20px;',
'        }',
'',
'        .button-container {',
'            text-align: center;',
'            margin-top: 20px;',
'        }',
'',
'        @media print {',
'            .print-button {',
'                display: none;',
'            }',
'        }',
'        ',
'    </style>'');',
'',
'    select SECTION_ID into SECTION from CH_ELEVES where SECTION_ID = :P8_IDREC;',
'    select NOM into NOM_ETUDIANT from CH_ELEVES where id = :P8_IDREC;',
'    select POST_NOM into POST_NOM from CH_ELEVES where id = :P8_IDREC;',
'    select CLASSE_ID into CLASSE_ID from CH_ELEVES where id = :P8_IDREC;',
'    ',
'    htp.p(''',
'        <div class="button-container">',
unistr('            <button class="print-button" onclick="printRecu()">Imprimer le re\00E7u</button>'),
'        </div>',
'        <script>',
'            function printRecu() {',
'                window.print();',
'            }',
'        </script>',
'    '');',
'',
'',
'    for x in (select ELEVE_ID, CLASSE_ID from CH_PAIEMENT where RECU_HEADER_ID = :P8_IDREC)',
'            loop',
'                select NOM INTO NOM_ETUDIANT FROM CH_ELEVES WHERE ID = X.ELEVE_ID;',
'                select POST_NOM INTO POST_NOM FROM CH_ELEVES WHERE ID = X.ELEVE_ID;',
'              ',
'',
'',
'    htp.p(''',
'        <div class="invoice-header">',
unistr('            <h1>Re\00E7u Scolaire</h1>'),
'            <p>IT SALAMA</p>',
'            <p>Adresse : 05, Av Femme Katangaise</p>',
unistr('            <p>T\00E9l\00E9phone : 089 23 45 67 89</p>'),
'        </div>',
'',
'        <div class="invoice-details">',
unistr('            <h3>Re\00E7u de :</h3>'),
'            <p>Nom : '' || htf.escape_sc(nom_etudiant) || ''</p>',
'            <p>Post Nom : '' || htf.escape_sc(post_nom) || ''</p>',
'            <p>Classe : '' || htf.escape_sc(classe_id) || ''</p>',
'            <h3>Date :</h3>',
'            <p>'' || htf.escape_sc(date_recu) || ''</p>',
'            <p>Montant : '' || htf.escape_sc(Montant) || '' $ </p>',
'            <p>Type de frais : '' || htf.escape_sc(type_frais) || ''  </p>',
'        </div>',
'',
'            <table style="width: 100%; border-collapse: collapse;">',
'        <tr>',
'            <th style="border: 1px solid #000;">Facturation</th>',
'            <th style="border: 1px solid #000;">Montant</th>',
'        </tr>',
'        <tr>',
'            <td style="border: 1px solid #000;">FRAIS</td>',
'            <td style="border: 1px solid #000;"> ''|| htf.escape_sc(type_frais) || ''</td>',
'        </tr>',
'        <tr class="total">',
'            <td style="border: 1px solid #000;">MONTANT</td>',
'            <td style="border: 1px solid #000;">'' || htf.escape_sc(Montant) || '' $ </td>',
'        </tr>',
'    </table>',
'      ',
'    '');',
'    end loop;',
'',
'end;'))
,p_plug_source_type=>'NATIVE_PLSQL'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(42052537571428536650)
,p_name=>'P8_IDREC'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(42052537327730536648)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(56843852520638000701)
,p_name=>'Imprimer le recu'
,p_event_sequence=>10
,p_bind_type=>'bind'
,p_bind_event_type=>'ready'
);
wwv_flow_imp.component_end;
end;
/
