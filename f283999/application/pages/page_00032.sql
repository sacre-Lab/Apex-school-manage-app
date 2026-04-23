prompt --application/pages/page_00032
begin
--   Manifest
--     PAGE: 00032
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
 p_id=>32
,p_name=>'IMPRIMER RECU'
,p_alias=>'IMPRIMER-RECU'
,p_page_mode=>'MODAL'
,p_step_title=>'IMPRIMER RECU'
,p_autocomplete_on_off=>'OFF'
,p_page_template_options=>'#DEFAULT#'
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'10'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(56843853950272000715)
,p_plug_name=>'TRPRINTING'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--removeHeader js-removeLandmark:t-Region--hiddenOverflow'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>4072358936313175081
,p_plug_display_sequence=>10
,p_location=>null
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'declare',
'    section VARCHAR2(100);',
'    nom_etudiant VARCHAR2(100);',
'   -- post_nom VARCHAR2(100);',
'    classes VARCHAR2(100);',
'    date_recu VARCHAR2(100);',
'    mois VARCHAR2(100);',
'    tranche VARCHAR2(100);',
'    montant NUMBER;',
'    type_frais VARCHAR(100); ',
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
'            display: flex;',
'            align-items: center;',
'            justify-content: space-between;',
'            margin-bottom: 30px;',
'        }',
'',
'        .school-info {',
'            text-align: center;',
'            flex: 1;',
'        }',
'',
'        /*.invoice-details {',
'            margin-bottom: 10px;',
'        }*/',
'',
'        .invoice-details {',
'        display: grid;',
'        grid-template-columns: repeat(3, 1fr);',
'        gap: 5px;',
'         margin-bottom: 10px;',
'        }',
'.invoice-details p {',
'  margin: 2px 0;',
'}',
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
'    </style>'');',
'',
'select ',
'    e.NOM || '' '' || e.POST_NOM',
'into ',
'    nom_etudiant',
'from ',
'    CH_PAIEMENT p',
'join ',
'    CH_ELEVES e on p.ELEVE_ID = e.ID',
'where ',
'    p.id = :P32_ID;  ',
'    ',
'   -- TO_CHAR(TYPE_DE_FRAIS)',
unistr('    -- Ajoutez une condition pour sp\00E9cifier l''enregistrement'),
'   -- select section_id into section from CH_ELEVES where id = :P32_ID;',
'    --select nom into nom_etudiant from CH_ELEVES where id = :P32_ID;',
'    --select post_nom into POST_NOM from CH_ELEVES where id = :P32_ID;',
'   -- select classe_id into classe_id from CH_ELEVES where id = :P32_ID;',
'    --select type_de_frais_id into type_frais from CH_PAIEMENT where id = :P32_ID;',
'     SELECT ',
'   c.CLASSE_NOM INTO classes FROM CH_PAIEMENT p ',
'   JOIN CH_CLASSE c ON TO_CHAR(c.ID) = p.CLASSE_ID',
'        WHERE p.ID = :P32_ID;',
'   ',
'   Select TYPE_DE_FRAIS INTO type_frais FROM CH_PAIEMENT p ',
'   JOIN CH_FRAIS f ON f.ID  = p.TYPE_DE_FRAIS_ID',
'        WHERE p.ID = :P32_ID;',
'',
'    --select CLASSE_NOM  into classe_id from CH_PAIEMENT where id = :P32_ID;',
'     --select "TYPE_DE_FRAIS" from "CH_FRAIS" x where x."ID" = a."TYPE_DE_FRAIS_ID") "TYPE_DE_FRAIS_ID",',
'    --select type_de_frais_id into type_frais from CH_PAIEMENT where id = :P32_ID;',
'    select NVL (m.mois, ''---'') into mois ',
'    from CH_PAIEMENT p ',
'    left join CH_MOIS_TRANCHE m on p.mois = m.id ',
'    where p.id = :P32_ID;',
'',
'',
'',
'     --select m.mois into mois from CH_PAIEMENT p ',
'     --JOIN CH_MOIS_TRANCHE m ON p.mois = m.id',
'     -- where p.id = :P32_ID;',
'    select tranche into tranche from CH_PAIEMENT where id = :P32_ID;',
'    select montant into montant from CH_PAIEMENT where id = :P32_ID; ',
'    select paiement_date into date_recu from CH_PAIEMENT where id = :P32_ID;',
'',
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
'    htp.p(''',
'        <div class="invoice-header">',
unistr('            <!-- Logo \00E9cole -->'),
'            <div>',
unistr('                <img src="#APP_IMAGES#Hermon.png" alt="Logo \00C9cole" style="height:80px; width:auto;">'),
'            </div>',
'',
'            <div class="school-info">',
unistr('                <h1>Re\00E7u Scolaire</h1>'),
unistr('                <p><b>C.S LA Ros\00E9e de l Hermon</b></p>'),
'                <p>Adresse : 05, Av Femme Katangaise</p>',
unistr('                <p>T\00E9l\00E9phone : 089 23 45 67 89</p>'),
'            </div>',
'        </div>',
' ',
'        <div class="invoice-details">',
'            ',
unistr('            <p><h5>Re\00E7u de l"eleve : '' || htf.escape_sc(nom_etudiant) || '' </h5> </p>'),
'            <p>Classe : '' || htf.escape_sc(classes) || ''</p>',
'            <!--p>Type de frais : '' || htf.escape_sc(type_frais) || ''  </p> ',
'            <p>Montant : '' || htf.escape_sc(montant) || '' $ </p>',
'            <p>Mois : '' || htf.escape_sc(mois) || ''  </p-->',
'            <p>Tranche : '' || htf.escape_sc(tranche) || '' </p>',
'           ',
'            <p>Date : '' || htf.escape_sc(date_recu) || ''</p>',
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
'',
'         <tr>',
'            <td style="border: 1px solid #000;">MOIS</td>',
'            <td style="border: 1px solid #000;"> ''|| htf.escape_sc(mois) || ''</td>',
'        </tr>',
'',
'        <tr>',
'            <td style="border: 1px solid #000;">MONTANT</td>',
'            <td style="border: 1px solid #000;">'' || htf.escape_sc(montant) || '' $ </td>',
'        </tr>',
'    </table>  ',
'      ',
'    '');',
' -- class="total" --',
'end;'))
,p_plug_source_type=>'NATIVE_PLSQL'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(56843854080437000716)
,p_name=>'P32_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(56843853950272000715)
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
);
wwv_flow_imp.component_end;
end;
/
