*&---------------------------------------------------------------------*
*& Report ZR_MATERIAL_ALV
*&---------------------------------------------------------------------*
*& Programa para exibir dados de material em ALV
*&---------------------------------------------------------------------*
REPORT zr_material_alv.

*&---------------------------------------------------------------------*
*& Tela de seleção
*&---------------------------------------------------------------------*
SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE TEXT-001.
  PARAMETERS: p_matnr TYPE mara-matnr OBLIGATORY.
SELECTION-SCREEN END OF BLOCK b1.

*&---------------------------------------------------------------------*
*& Variáveis globais
*&---------------------------------------------------------------------*
DATA: go_material_alv TYPE REF TO zcl_material_alv,
      gt_data         TYPE zcl_material_alv=>tt_material_data.

*&---------------------------------------------------------------------*
*& Eventos
*&---------------------------------------------------------------------*
INITIALIZATION.
  " Inicialização do programa
  SET TITLEBAR 'TITLE'.

AT SELECTION-SCREEN.
  " Validação do parâmetro de entrada
  IF p_matnr IS INITIAL.
    MESSAGE 'Material deve ser informado!' TYPE 'E'.
  ENDIF.

START-OF-SELECTION.
  " Processamento principal
  PERFORM process_data.

*&---------------------------------------------------------------------*
*& Form process_data
*&---------------------------------------------------------------------*
FORM process_data.
  " Criar instância da classe
  CREATE OBJECT go_material_alv.

  " Definir parâmetro de material
  go_material_alv->set_material_parameter( p_matnr ).

  " Obter dados do material
  gt_data = go_material_alv->get_material_data( ).

  " Verificar se existem dados
  IF gt_data IS INITIAL.
    MESSAGE 'Nenhum dado encontrado para o material informado!' TYPE 'I'.
    RETURN.
  ENDIF.

  " Exibir ALV
  go_material_alv->display_alv( gt_data ).

ENDFORM.