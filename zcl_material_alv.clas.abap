*&---------------------------------------------------------------------*
*& Class ZCL_MATERIAL_ALV
*&---------------------------------------------------------------------*
*& Classe para geração de ALV com dados de materiais
*&---------------------------------------------------------------------*
CLASS zcl_material_alv DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES: BEGIN OF ty_material_data,
             matnr TYPE mara-matnr,
             maktx TYPE makt-maktx,
             mtart TYPE mara-mtart,
             matkl TYPE mara-matkl,
             meins TYPE mara-meins,
             brgew TYPE mara-brgew,
             ntgew TYPE mara-ntgew,
             volum TYPE mara-volum,
             voleh TYPE mara-voleh,
             erdat TYPE mara-erdat,
             ernam TYPE mara-ernam,
           END OF ty_material_data.

    TYPES: tt_material_data TYPE TABLE OF ty_material_data.

    METHODS: constructor,
             set_material_parameter
               IMPORTING iv_material TYPE mara-matnr,
             get_material_data
               RETURNING VALUE(rt_data) TYPE tt_material_data,
             display_alv
               IMPORTING it_data TYPE tt_material_data.

  PRIVATE SECTION.
    DATA: mv_material TYPE mara-matnr.

    METHODS: build_fieldcatalog
               RETURNING VALUE(rt_fieldcat) TYPE lvc_t_fcat,
             build_layout
               RETURNING VALUE(rs_layout) TYPE lvc_s_layo.

ENDCLASS.

CLASS zcl_material_alv IMPLEMENTATION.

  METHOD constructor.
    " Inicialização da classe
  ENDMETHOD.

  METHOD set_material_parameter.
    mv_material = iv_material.
  ENDMETHOD.

  METHOD get_material_data.
    DATA: lt_data TYPE tt_material_data.

    " Seleção dos dados do material
    SELECT m~matnr,
           t~maktx,
           m~mtart,
           m~matkl,
           m~meins,
           m~brgew,
           m~ntgew,
           m~volum,
           m~voleh,
           m~erdat,
           m~ernam
      FROM mara AS m
      LEFT JOIN makt AS t ON m~matnr = t~matnr
                         AND t~spras = sy-langu
      INTO TABLE lt_data
      WHERE m~matnr = mv_material.

    rt_data = lt_data.
  ENDMETHOD.

  METHOD display_alv.
    DATA: lo_alv     TYPE REF TO cl_gui_alv_grid,
          lo_container TYPE REF TO cl_gui_custom_container,
          lt_fieldcat TYPE lvc_t_fcat,
          ls_layout  TYPE lvc_s_layo.

    " Criar container
    CREATE OBJECT lo_container
      EXPORTING
        container_name = 'ALV_CONTAINER'.

    " Criar ALV Grid
    CREATE OBJECT lo_alv
      EXPORTING
        i_parent = lo_container.

    " Configurar field catalog
    lt_fieldcat = build_fieldcatalog( ).

    " Configurar layout
    ls_layout = build_layout( ).

    " Exibir ALV
    CALL METHOD lo_alv->set_table_for_first_display
      EXPORTING
        is_layout       = ls_layout
      CHANGING
        it_outtab       = it_data
        it_fieldcatalog = lt_fieldcat.

  ENDMETHOD.

  METHOD build_fieldcatalog.
    DATA: ls_fieldcat TYPE lvc_s_fcat.

    " Material
    ls_fieldcat-fieldname = 'MATNR'.
    ls_fieldcat-ref_table = 'MARA'.
    ls_fieldcat-ref_field = 'MATNR'.
    ls_fieldcat-coltext = 'Material'.
    ls_fieldcat-outputlen = 18.
    APPEND ls_fieldcat TO rt_fieldcat.

    " Descrição
    ls_fieldcat-fieldname = 'MAKTX'.
    ls_fieldcat-ref_table = 'MAKT'.
    ls_fieldcat-ref_field = 'MAKTX'.
    ls_fieldcat-coltext = 'Descrição'.
    ls_fieldcat-outputlen = 40.
    APPEND ls_fieldcat TO rt_fieldcat.

    " Tipo de material
    ls_fieldcat-fieldname = 'MTART'.
    ls_fieldcat-ref_table = 'MARA'.
    ls_fieldcat-ref_field = 'MTART'.
    ls_fieldcat-coltext = 'Tipo Material'.
    ls_fieldcat-outputlen = 4.
    APPEND ls_fieldcat TO rt_fieldcat.

    " Grupo de material
    ls_fieldcat-fieldname = 'MATKL'.
    ls_fieldcat-ref_table = 'MARA'.
    ls_fieldcat-ref_field = 'MATKL'.
    ls_fieldcat-coltext = 'Grupo Material'.
    ls_fieldcat-outputlen = 9.
    APPEND ls_fieldcat TO rt_fieldcat.

    " Unidade de medida
    ls_fieldcat-fieldname = 'MEINS'.
    ls_fieldcat-ref_table = 'MARA'.
    ls_fieldcat-ref_field = 'MEINS'.
    ls_fieldcat-coltext = 'Unidade'.
    ls_fieldcat-outputlen = 3.
    APPEND ls_fieldcat TO rt_fieldcat.

    " Peso bruto
    ls_fieldcat-fieldname = 'BRGEW'.
    ls_fieldcat-ref_table = 'MARA'.
    ls_fieldcat-ref_field = 'BRGEW'.
    ls_fieldcat-coltext = 'Peso Bruto'.
    ls_fieldcat-outputlen = 13.
    ls_fieldcat-decimals_o = 3.
    APPEND ls_fieldcat TO rt_fieldcat.

    " Peso líquido
    ls_fieldcat-fieldname = 'NTGEW'.
    ls_fieldcat-ref_table = 'MARA'.
    ls_fieldcat-ref_field = 'NTGEW'.
    ls_fieldcat-coltext = 'Peso Líquido'.
    ls_fieldcat-outputlen = 13.
    ls_fieldcat-decimals_o = 3.
    APPEND ls_fieldcat TO rt_fieldcat.

    " Volume
    ls_fieldcat-fieldname = 'VOLUM'.
    ls_fieldcat-ref_table = 'MARA'.
    ls_fieldcat-ref_field = 'VOLUM'.
    ls_fieldcat-coltext = 'Volume'.
    ls_fieldcat-outputlen = 13.
    ls_fieldcat-decimals_o = 3.
    APPEND ls_fieldcat TO rt_fieldcat.

    " Unidade de volume
    ls_fieldcat-fieldname = 'VOLEH'.
    ls_fieldcat-ref_table = 'MARA'.
    ls_fieldcat-ref_field = 'VOLEH'.
    ls_fieldcat-coltext = 'Unid. Volume'.
    ls_fieldcat-outputlen = 3.
    APPEND ls_fieldcat TO rt_fieldcat.

    " Data de criação
    ls_fieldcat-fieldname = 'ERDAT'.
    ls_fieldcat-ref_table = 'MARA'.
    ls_fieldcat-ref_field = 'ERDAT'.
    ls_fieldcat-coltext = 'Data Criação'.
    ls_fieldcat-outputlen = 10.
    APPEND ls_fieldcat TO rt_fieldcat.

    " Usuário criador
    ls_fieldcat-fieldname = 'ERNAM'.
    ls_fieldcat-ref_table = 'MARA'.
    ls_fieldcat-ref_field = 'ERNAM'.
    ls_fieldcat-coltext = 'Usuário'.
    ls_fieldcat-outputlen = 12.
    APPEND ls_fieldcat TO rt_fieldcat.

  ENDMETHOD.

  METHOD build_layout.
    rs_layout-zebra = 'X'.
    rs_layout-cwidth_opt = 'X'.
    rs_layout-sel_mode = 'A'.
    rs_layout-grid_title = 'Dados do Material'.
  ENDMETHOD.

ENDCLASS.