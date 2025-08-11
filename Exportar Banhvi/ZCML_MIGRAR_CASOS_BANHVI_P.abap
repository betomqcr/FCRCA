*&---------------------------------------------------------------------*
*&  Include           ZCML_MIGRAR_CASOS_BANHVI_P
*&---------------------------------------------------------------------*


*&---------------------------------------------------------------------*
*&      Form  f_fill_event
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_T_EVENTS text
*----------------------------------------------------------------------*
FORM f_fill_event  USING    p_t_events TYPE slis_t_event.

  DATA: w_ls_event TYPE slis_alv_event.

* Toma los eventos
  CALL FUNCTION 'REUSE_ALV_EVENTS_GET'
    EXPORTING
      i_list_type = 0
    IMPORTING
      et_events   = p_t_events.

* Selecciono el evento 'TOP_OF_PAGE' y le seteo el FORM a ejecutar
  CLEAR w_ls_event.

  READ TABLE p_t_events WITH KEY name = slis_ev_top_of_page
  INTO w_ls_event.
  IF sy-subrc = 0.
    MOVE 'F_TOP_OF_PAGE' TO w_ls_event-form.
    APPEND w_ls_event TO p_t_events.
  ENDIF.


ENDFORM.                    " F_FILL_EVENT
*&---------------------------------------------------------------------*
*&      Form  F_CARGAR_FIELDCAT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_W_FIELDCAT  text
*----------------------------------------------------------------------*
FORM f_cargar_fieldcat TABLES wa_fieldcat TYPE slis_t_fieldcat_alv.

  DATA: w_lv_posicion TYPE i.
  CLEAR w_fieldcat.

  PERFORM f_fill_event USING w_t_events.

  REFRESH w_fieldcat.

  ADD 1 TO w_lv_posicion.
  wa_fieldcat-col_pos   = w_lv_posicion.
  wa_fieldcat-fieldname = 'RANL'.
  wa_fieldcat-ref_fieldname = 'RANL'.
  wa_fieldcat-ref_tabname = 'VDARL'.
*  WA_FIELDCAT-SELTEXT_L = 'Documento'.
*  WA_FIELDCAT-OUTPUTLEN = 6 .
  wa_fieldcat-just = 'R'.
  wa_fieldcat-tabname = 'TS_ALV'.
  APPEND wa_fieldcat.
  CLEAR  wa_fieldcat.

  ADD 1 TO w_lv_posicion.
  wa_fieldcat-col_pos   = w_lv_posicion.
  wa_fieldcat-fieldname = 'GSART'.
  wa_fieldcat-ref_fieldname = 'GSART' .
  wa_fieldcat-ref_tabname = 'VDARL'.
  wa_fieldcat-just = 'L'.
  wa_fieldcat-tabname = 'TS_ALV'.
  APPEND wa_fieldcat.
  CLEAR  wa_fieldcat.


*  ADD 1 TO W_LV_POSICION.
*  WA_FIELDCAT-COL_POS   = W_LV_POSICION.
*  WA_FIELDCAT-FIELDNAME = 'ZZFEFORMBONO'.
*  WA_FIELDCAT-REF_FIELDNAME = 'ZZFEFORMBONO'.
*  WA_FIELDCAT-REF_TABNAME = 'VDARL'.
*  WA_FIELDCAT-JUST = 'L'.
*  WA_FIELDCAT-TABNAME = 'TS_ALV'.
*  APPEND WA_FIELDCAT.
*  CLEAR  WA_FIELDCAT.
*
*  ADD 1 TO W_LV_POSICION.
*  WA_FIELDCAT-COL_POS   = W_LV_POSICION.
*  WA_FIELDCAT-FIELDNAME = 'ZZFEEMBONO'.
*  WA_FIELDCAT-REF_FIELDNAME ='ZZFEEMBONO'.
*  WA_FIELDCAT-REF_TABNAME = 'VDARL' .
*  WA_FIELDCAT-JUST = 'L'.
*  WA_FIELDCAT-TABNAME = 'TS_ALV'.
*  APPEND WA_FIELDCAT.
*  CLEAR  WA_FIELDCAT.

  ADD 1 TO w_lv_posicion.
  wa_fieldcat-col_pos   = w_lv_posicion.
  wa_fieldcat-fieldname = 'IDNUMBER'.
  wa_fieldcat-ref_fieldname ='IDNUMBER'.
  wa_fieldcat-ref_tabname =  'BUT0ID'.
  wa_fieldcat-seltext_l = 'Identificación '.
  wa_fieldcat-outputlen = 12 .
  wa_fieldcat-just = 'L'.
  wa_fieldcat-tabname = 'TS_ALV'.
  APPEND wa_fieldcat.
  CLEAR  wa_fieldcat.

  ADD 1 TO w_lv_posicion.
  wa_fieldcat-col_pos   = w_lv_posicion.
  wa_fieldcat-fieldname = 'NAME'.
  wa_fieldcat-seltext_l = 'Nombre' .
  wa_fieldcat-just = 'C'.
  wa_fieldcat-outputlen = 50 .
  wa_fieldcat-tabname = 'TS_ALV'.
  APPEND wa_fieldcat.
  CLEAR  wa_fieldcat.

  ADD 1 TO w_lv_posicion.
  wa_fieldcat-col_pos   = w_lv_posicion.
  wa_fieldcat-fieldname = 'ZZBONOMAX'.
*  WA_FIELDCAT-REF_FIELDNAME = 'ZZBONOMAX'.
*  WA_FIELDCAT-REF_TABNAME ='VDARL' .
  wa_fieldcat-seltext_l = 'Monto bono'.
  wa_fieldcat-outputlen = 12 .
  wa_fieldcat-just = 'R'.
  wa_fieldcat-tabname = 'TS_ALV'.
  APPEND wa_fieldcat.
  CLEAR  wa_fieldcat.

*  add 1 to w_lv_posicion.
*  wa_fieldcat-fieldname = 'SELECT'.
*  wa_fieldcat-tabname = 'TS_ALV'.
*  wa_fieldcat-key_sel = 'X'.
*  APPEND WA_FIELDCAT.

  PERFORM f_init_header.


ENDFORM.                    " F_CARGAR_FIELDCAT
*&---------------------------------------------------------------------*
*&      Form  F_INIT_HEADER
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f_init_header .

  DATA: wa_header   TYPE slis_listheader.

* Cargo el Título
  wa_header-typ = 'H'.

  wa_header-info = 'FUNDACIÓN COSTA RICA - CANANDA' .

  APPEND  wa_header TO w_gt_header.

  wa_header-typ = 'S'.
  wa_header-key  = 'Reporte'.
  wa_header-info = 'Migración de casos BANHVI'.
  APPEND  wa_header TO w_gt_header.


ENDFORM.                    " F_INIT_HEADER


*&---------------------------------------------------------------------*
*&      Form  f_layout
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM f_layout.
  w_layout-box_fieldname = 'SELECT'.
  w_layout-zebra = 'X'.

  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
      i_callback_program       = w_lv_repid
      i_callback_top_of_page   = 'TOP_OF_PAGE'   " llama al form
      i_callback_pf_status_set = 'F_ALV_STATUS'
      is_layout                = w_layout
*     I_BACKGROUND_ID          = 'ALV_BACKGROUND' " imagen de fondo
      i_callback_user_command  = 'F_USER_COMMAND'
      it_fieldcat              = w_fieldcat[]
      it_events                = w_t_events
      i_save                   = 'X'
    TABLES
      t_outtab                 = ts_alv[].


ENDFORM.                    "f_layout


*&---------------------------------------------------------------------*
*&      Form  F_INIT_HEADER
*&---------------------------------------------------------------------*
*      TOP_OF_PAGE
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f_top_of_page .
* Pasa a la cabecera el logo
  CALL FUNCTION 'REUSE_ALV_COMMENTARY_WRITE'
    EXPORTING
      i_logo             = 'ENJOYSAP_LOGO'  "Logo
      it_list_commentary = w_gt_header.
ENDFORM.                    "F_TOP_OF_PAGE
*&---------------------------------------------------------------------*
*&      Form  F_OBTENER_DATOS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM 	f_obtener_datos .

  REFRESH: ts_operaciones.
  DATA: wa_fech0 TYPE datum.
  CLEAR wa_fech0.

  IF p_chkbox IS INITIAL.

    SELECT   bukrs
             ranl
             gsart
             zzfeformbono
             zzfeembono
             idnumber
             name_last
             name_lst2
             name_first
             name_org1
             zzbonomax
             but000~type
             rdarnehm
             zzfiscal
             zznotario
             zzprorespon
             zztrasocial
             zzanalista
             derf
             zzestrato
             bp_constructora
      INTO TABLE ts_operaciones
      FROM vdarl
      INNER JOIN but0id
      ON vdarl~rdarnehm EQ but0id~partner
      INNER JOIN but000
      ON vdarl~rdarnehm EQ but000~partner
       WHERE gsart IN ('ZBA', 'ZCB' , 'ZPI' )
         AND zzorgcolab IN p_orgcol
         AND zzanalista IN p_analis
         AND derf       IN p_derf
         AND ranl       IN p_ranl
         AND zzfeembono EQ  wa_fech0                        "'00000000'
         AND zzfeformbono EQ wa_fech0                       "'00000000'
         AND zzmigdate    EQ wa_fech0   "'00000000'.
         AND sstati   IN ('01','20','60').
*    validar que la fecha de migracion este vacia.

    IF sy-subrc NE 0.
      MESSAGE 'No se encontraron operaciones' TYPE 'W'.
      EXIT.
    ENDIF.
  ELSE.


    SELECT   bukrs
             ranl
             gsart
             zzfeformbono
             zzfeembono
             idnumber
             name_last
             name_lst2
             name_first
             name_org1
             zzbonomax
             but000~type
             rdarnehm
             zzfiscal
             zznotario
             zzprorespon
             zztrasocial
             zzanalista
             derf
             zzestrato
             bp_constructora
      INTO TABLE ts_operaciones
      FROM vdarl
      INNER JOIN but0id
      ON vdarl~rdarnehm EQ but0id~partner
      INNER JOIN but000
      ON vdarl~rdarnehm EQ but000~partner
       WHERE gsart IN ('ZBA', 'ZCB' , 'ZPI' )
         AND zzorgcolab IN p_orgcol
         AND zzanalista IN p_analis
         AND derf       IN p_derf
         AND ranl       IN p_ranl
         AND zzfeembono EQ  wa_fech0                        "'00000000'
         AND zzfeformbono EQ wa_fech0                       "'00000000'
*         AND zzmigdate    EQ wa_fech0   "'00000000'.
         AND sstati   IN ('01','20','60').
*    validar que la fecha de migracion este vacia.

    IF sy-subrc NE 0.
      MESSAGE 'No se encontraron operaciones' TYPE 'W'.
      EXIT.
    ENDIF.
  ENDIF.


  UNASSIGN <fs_operacion>.
  REFRESH ts_alv.
  LOOP AT ts_operaciones ASSIGNING <fs_operacion>.
    CLEAR wa_alv.

    MOVE: <fs_operacion>-bukrs TO wa_alv-bukrs,
          <fs_operacion>-ranl TO wa_alv-ranl,
          <fs_operacion>-gsart TO wa_alv-gsart,
          <fs_operacion>-zzfeformbono TO wa_alv-zzfeformbono,
          <fs_operacion>-zzfeembono TO wa_alv-zzfeembono,
          <fs_operacion>-idnumber TO wa_alv-idnumber,
          <fs_operacion>-zzbonomax TO  wa_alv-zzbonomax,
          <fs_operacion>-rdarnehm  TO  wa_alv-rdarnehm,
          <fs_operacion>-fiscal  TO wa_alv-fiscal,
          <fs_operacion>-notario  TO  wa_alv-notario,
          <fs_operacion>-prorespon  TO  wa_alv-prorespon,
          <fs_operacion>-trasocial  TO   wa_alv-trasocial,
          <fs_operacion>-analista   TO   wa_alv-analista,
          <fs_operacion>-derf       TO   wa_alv-derf,
          <fs_operacion>-estrato    TO   wa_alv-estrato,
          <fs_operacion>-bp_constructora  TO   wa_alv-bp_constructora.

    CASE <fs_operacion>-type.
      WHEN '1'.
        CONCATENATE <fs_operacion>-name_last
                    <fs_operacion>-name_lst2
                    <fs_operacion>-name_first
              INTO wa_alv-name
              SEPARATED BY space.
      WHEN '2'.
        MOVE <fs_operacion>-name_org1 TO wa_alv-name.

      WHEN OTHERS.
    ENDCASE.

    APPEND wa_alv TO ts_alv.

  ENDLOOP.

ENDFORM.                    " F_OBTENER_DATOS


*------------------------------------------------------------------*
*       FORM USER_COMMAND                                          *
*------------------------------------------------------------------*
*       --> R_UCOMM                                                *
*       --> RS_SELFIELD                                            *
*------------------------------------------------------------------*
FORM f_user_command USING r_ucomm LIKE sy-ucomm
                   rs_selfield TYPE slis_selfield.

* Check function code
  CASE r_ucomm.
    WHEN '&IC1'.


    WHEN '&DATA_SAVE'.  "user presses SAVE
    WHEN '%PC' .

    WHEN 'GUARDAR' .
      PERFORM f_procesar_operaciones.
  ENDCASE.
ENDFORM.                    "f_user_command


*&---------------------------------------------------------------------*
*&      Form  f_alv_status
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->RT_EXTAB   text
*----------------------------------------------------------------------*
FORM f_alv_status USING rt_extab TYPE slis_t_extab.

*SET TITLEBAR 'TITULO'.
  SET PF-STATUS 'ZSTANDA02'.

ENDFORM. " alv_status
*&---------------------------------------------------------------------*
*&      Form  F_PROCESAR_OPERACIONES
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f_procesar_operaciones .

  UNASSIGN <fs_alv>.
  REFRESH ts_bp.
  REFRESH ts_profe_bps.
  REFRESH ts_ranl. " contratos
  DATA: wa_ranl TYPE y_ranl.
* Obtener los bp para crear el archivo de clientes.
  LOOP AT ts_alv ASSIGNING <fs_alv> WHERE select EQ 'X'.

** personas
    CLEAR wa_bp.
    CLEAR wa_profe_bp.
    CLEAR wa_ranl.

    MOVE <fs_alv>-rdarnehm TO wa_bp.

    APPEND wa_bp TO ts_bp.

*** profesionales
* Construcora
    IF <fs_alv>-bp_constructora IS NOT INITIAL.
      wa_bp_constructora = <fs_alv>-bp_constructora.
      APPEND wa_bp_constructora  TO ts_profe_bps.
    ENDIF.

    IF <fs_alv>-fiscal IS NOT INITIAL.
      wa_profe_bp = <fs_alv>-fiscal.
      APPEND wa_profe_bp TO ts_profe_bps.
    ENDIF.
    IF <fs_alv>-notario IS NOT INITIAL.
      CLEAR wa_profe_bp.
      wa_profe_bp = <fs_alv>-notario.
      APPEND wa_profe_bp TO ts_profe_bps.
    ENDIF.
    IF <fs_alv>-prorespon IS NOT INITIAL.
      CLEAR wa_profe_bp.
      wa_profe_bp = <fs_alv>-prorespon.
      APPEND wa_profe_bp TO ts_profe_bps.
    ENDIF.
    IF <fs_alv>-trasocial IS NOT INITIAL.
      CLEAR wa_profe_bp.
      wa_profe_bp = <fs_alv>-trasocial.
      APPEND wa_profe_bp TO ts_profe_bps.
    ENDIF.
    IF <fs_alv>-analista IS NOT INITIAL.
      CLEAR wa_profe_bp.
      wa_profe_bp = <fs_alv>-analista.
      APPEND wa_profe_bp TO ts_profe_bps.
    ENDIF.

* tabla de solicitudes, casos,
    wa_ranl-ranl = <fs_alv>-ranl.
    wa_ranl-bukrs = <fs_alv>-bukrs.
    APPEND wa_ranl TO ts_ranl .

  ENDLOOP.

  PERFORM f_crear_profesio.
  PERFORM f_crear_personas.
  PERFORM f_crear_estados.

  PERFORM f_crear_casos.

  PERFORM f_crear_operacio.

  PERFORM f_crear_nucleos.

  PERFORM f_crear_doc_contacto.

  PERFORM f_crear_lotes.

  PERFORM f_crear_construc.

  PERFORM f_crear_piezas.

  PERFORM f_crear_acabados.

  PERFORM f_crear_aportes.

  PERFORM f_crear_gastos.

  PERFORM f_crear_respuestas.

  PERFORM f_crea_complementos.

  PERFORM f_actualizar_fecha_migra.

  PERFORM f_exportar_datos TABLES ts_log USING 'Log errores'.

ENDFORM.                    " F_PROCESAR_OPERACIONES
*&---------------------------------------------------------------------*
*&      Form  F_CREAR_PERSONAS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f_crear_personas .

* seleccionar personas
  READ TABLE ts_bp INDEX 1.
  IF sy-subrc EQ 0.
*  IF ts_bp IS NOT INITIAL.

    SORT ts_bp BY partner.
    DELETE ADJACENT DUPLICATES FROM ts_bp.
* seleccionamos el grupo familiar.
    SELECT partner1
      FROM but050
      INTO TABLE ts_bp_grpfam
      FOR ALL ENTRIES IN ts_bp
      WHERE partner2 EQ ts_bp-partner
        AND reltyp  EQ 'ZBUR02'.
*
*
*  FIELD-SYMBOLS: <fs_bps> LIKE LINE OF ts_profe_bps.
*     LOOP AT ts_profe_bps ASSIGNING <fs_bps>.
*
*      READ TABLE ts_profesios ASSIGNING <fs_profesio> WITH KEY partner = <fs_bps>-partner BINARY SEARCH.
*      IF ( sy-subrc = 0 AND <fs_profesio> IS ASSIGNED ).
*       move  <fs_bps>-partner to bp-partner.
*       APPEND bp-partner TO ts_bp.
*      endif.
*     endloop.

    IF ts_bp_grpfam IS NOT INITIAL.
** borro grupo familiares repetidos
      SORT ts_bp_grpfam BY partner.
      DELETE ADJACENT DUPLICATES FROM ts_bp_grpfam COMPARING partner.
** selecciono los miembros del grupo familiar y los agrego a la tabla interna de bp.
      SELECT partner2
        FROM but050
        APPENDING TABLE ts_bp
        FOR ALL ENTRIES IN ts_bp_grpfam
        WHERE partner1 EQ ts_bp_grpfam-partner
          AND reltyp  EQ 'ZBUR02'.

      SORT ts_bp BY partner.
      DELETE ADJACENT DUPLICATES FROM ts_bp.
    ENDIF.

    REFRESH: ts_niveledus,
             ts_tipidentis,
             ts_estcivils.

** seleccion de niveles educativos
    SELECT cod_sap
           cod_banhvi
      FROM zbp002eqniveledu
      INTO TABLE ts_niveledus.
** seleccion de tipos de identificacion
    SELECT cod_sap
           cod_banhvi
     FROM zbp004eqtipoiden
      INTO TABLE ts_tipidentis.
**** seleccion de equivalencias de estado civil
*   select cod_sap
*          cod_banhvi
*    from ZBP003EQESTCIVIL
*     into table ts_estcivils.

    SELECT t1~partner
         idnumber
         xsexm
         xsexf
         name_last
         name_lst2
         name_first
         name_org1
         frt
         t1~birthdt
         t2~type
         grp
         cod_banhvi
         t1~type
    INTO TABLE ts_personas
    FROM  but000 AS t1
    LEFT JOIN but0id AS t2
    ON t1~partner EQ t2~partner
    LEFT JOIN bp3010 AS t4
    ON t1~partner EQ t4~partner AND t4~grp_typ EQ '902'
    LEFT JOIN zbp003eqestcivil AS t6
    ON t1~marst EQ t6~cod_sap
    FOR ALL ENTRIES IN ts_bp
    WHERE t1~partner EQ  ts_bp-partner .


    SELECT t1~partner
             idnumber
             xsexm
             xsexf
             name_last
             name_lst2
             name_first
             name_org1
             frt
             t1~birthdt
             t2~type
             grp
             cod_banhvi
             t1~type
        APPENDING TABLE ts_personas
        FROM  but000 AS t1
        LEFT JOIN but0id AS t2
        ON t1~partner EQ t2~partner
        LEFT JOIN bp3010 AS t4
        ON t1~partner EQ t4~partner
        LEFT JOIN zbp003eqestcivil AS t6
        ON t1~marst EQ t6~cod_sap
        FOR ALL ENTRIES IN ts_profe_bps
        WHERE t1~partner EQ  ts_profe_bps-partner .

    DELETE ADJACENT DUPLICATES FROM ts_personas COMPARING partner.


*      seleccionar los parametros de casos
    REFRESH ts_parambanhvi.

    SELECT *
      INTO TABLE ts_parambanhvi
      FROM zparambanhvi
      WHERE tipo EQ 'PERSONAS' .

    CLEAR wa_f_persona.
* TG_NIVEL_EDUCATIVO
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY campo_fcc = 'TG_NIVEL_EDUCATIVO'.

    IF sy-subrc EQ 0.
      wa_f_persona-tg_nivel = <fs_parambanhvi>-valor.
    ELSE.
      CLEAR wa_log.
      wa_log-archi = 'Personas'.
      wa_log-descrip = text-075.
      APPEND wa_log TO ts_log.
    ENDIF.

* TG_GENERO
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY campo_fcc = 'TG_GENERO'.
    IF sy-subrc EQ 0.
      wa_f_persona-tg_genero = <fs_parambanhvi>-valor.
    ELSE.
      CLEAR wa_log.
      wa_log-archi = 'Personas'.
      wa_log-descrip = text-076.
      APPEND wa_log TO ts_log.
    ENDIF.
*  TG_IDENTIFICACION
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY campo_fcc = 'TG_IDENTIFICACION'.
    IF sy-subrc EQ 0.
      wa_f_persona-tg_identi = <fs_parambanhvi>-valor.
    ELSE.
      CLEAR wa_log.
      wa_log-archi = 'Personas'.
      wa_log-descrip = text-077.
      APPEND wa_log TO ts_log.
    ENDIF.


*  TG_ESTADO_CIVIL
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY campo_fcc = 'TG_ESTADO_CIVIL'.
    IF sy-subrc EQ 0.
      wa_f_persona-tg_estcivil = <fs_parambanhvi>-valor.
    ELSE.
      CLEAR wa_log.
      wa_log-archi = 'Personas'.
      wa_log-descrip = text-078.
      APPEND wa_log TO ts_log.
    ENDIF.

*   CG_ACTIVIDAD
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY campo_fcc = 'CG_ACTIVIDAD'.
    IF sy-subrc EQ 0.
      wa_f_persona-cg_actividad = <fs_parambanhvi>-valor.
    ELSE.
      CLEAR wa_log.
      wa_log-archi = 'Personas'.
      wa_log-descrip = text-079.
      APPEND wa_log TO ts_log.
    ENDIF.

*  CE_ACTIVIDAD
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY campo_fcc = 'CE_ACTIVIDAD'.
    IF sy-subrc EQ 0.
      wa_f_persona-ce_actividad = <fs_parambanhvi>-valor.
    ELSE.
      CLEAR wa_log.
      wa_log-archi = 'Personas'.
      wa_log-descrip = text-080.
      APPEND wa_log TO ts_log.
    ENDIF.



  ENDIF.


  UNASSIGN <fs_persona>.
  REFRESH ts_f_personas.
  LOOP AT ts_personas ASSIGNING <fs_persona>.

    MOVE: <fs_persona>-id_persona TO wa_f_persona-id_persona,
          <fs_persona>-observa    TO wa_f_persona-observa,
          ''                      TO wa_f_persona-id_padron,
          <fs_persona>-te_estcivil TO wa_f_persona-te_estcivil.

* FEC_NACIMIENTO
    CONCATENATE <fs_persona>-fe_naci+6(2) <fs_persona>-fe_naci+4(2) <fs_persona>-fe_naci+0(4)
           INTO wa_f_persona-fe_naci.

    IF  wa_f_persona-fe_naci IS INITIAL OR wa_f_persona-fe_naci EQ '00000000'.
      SELECT SINGLE gbdat INTO wa_f_persona-fe_naci FROM lfa1 WHERE lifnr EQ <fs_persona>-partner.
      CONCATENATE <fs_persona>-fe_naci+6(2) <fs_persona>-fe_naci+4(2) <fs_persona>-fe_naci+0(4)
       INTO wa_f_persona-fe_naci.
    ENDIF.

* nombre de la persona
    CASE  <fs_persona>-type.
      WHEN '1'.
        CONCATENATE  <fs_persona>-name_last
                     <fs_persona>-name_lst2
                     <fs_persona>-name_first
              INTO wa_f_persona-nom_persona
              SEPARATED BY space.
      WHEN '2'.
        MOVE  <fs_persona>-name_org1 TO wa_f_persona-nom_persona.

      WHEN OTHERS.
    ENDCASE.

* tipo de identificacion
    CLEAR wa_tipidenti.
    READ TABLE ts_tipidentis
     INTO wa_tipidenti
      WITH KEY cod_sap = <fs_persona>-te_ident.
    MOVE wa_tipidenti-cod_banhvi TO wa_f_persona-te_ident .
* nivel educativo
    CLEAR wa_niveledu.
    wa_niveledu = '4'. "Defaul
    READ TABLE ts_niveledus
    INTO wa_niveledu
    WITH KEY cod_sap = <fs_persona>-te_nivel.
    MOVE wa_niveledu-cod_banhvi TO wa_f_persona-te_nivel.
    IF wa_niveledu-cod_banhvi IS INITIAL. wa_f_persona-te_nivel = '4'. ENDIF.

*    TE_GENERO
    IF <fs_persona>-genero_m EQ 'X'.
      wa_f_persona-te_genero = 'M'.
    ELSEIF <fs_persona>-genero_f EQ 'X'.
      wa_f_persona-te_genero = 'F'.
    ELSE.
      wa_f_persona-te_genero = 'NA'.
    ENDIF.


** concatenacion en un string
    CLEAR wa_string.
    CONCATENATE wa_f_persona-id_persona
                wa_f_persona-tg_identi
                wa_f_persona-te_ident
                wa_f_persona-tg_nivel
                wa_f_persona-te_nivel
                wa_f_persona-tg_genero
                wa_f_persona-te_genero
                wa_f_persona-tg_estcivil
                wa_f_persona-te_estcivil
                wa_f_persona-cg_actividad
                wa_f_persona-ce_actividad
                wa_f_persona-nom_persona
                wa_f_persona-observa
                wa_f_persona-id_padron
                wa_f_persona-fe_naci
         INTO wa_string
         SEPARATED BY '|'.
    CONCATENATE wa_string
                '|'
           INTO wa_string.
    IF <fs_persona>-type EQ '1'.
      APPEND wa_string TO ts_f_personas.
    ENDIF.
  ENDLOOP.

  UNASSIGN <fs_operacion>.
  LOOP AT ts_operaciones ASSIGNING <fs_operacion>.
    "    READ TABLE ts_personas INTO <fs_persona> WITH KEY  partner  = <fs_operacion>-rdarnehm .
    "    IF sy-subrc EQ 4.

    CLEAR wa_zvdarl.
    SELECT SINGLE *
  FROM zvdarl
  INTO wa_zvdarl
  WHERE bukrs EQ <fs_operacion>-bukrs
    AND ranl  EQ <fs_operacion>-ranl.

    IF sy-subrc EQ 0.
      CLEAR wa_f_persona.
      MOVE  wa_zvdarl-id_constructora TO wa_f_persona-id_persona.
      MOVE '4003' TO wa_f_persona-tg_identi.
      MOVE 'CJ' TO wa_f_persona-te_ident.
      MOVE '4004' TO wa_f_persona-tg_nivel.
      MOVE 'ND' TO wa_f_persona-te_nivel.
      MOVE '4005' TO wa_f_persona-tg_genero.
      MOVE 'I' TO wa_f_persona-te_genero.
      MOVE '4006' TO wa_f_persona-tg_estcivil.
      MOVE 'NA' TO wa_f_persona-te_estcivil.
      MOVE '0' TO wa_f_persona-cg_actividad.
      MOVE '0' TO wa_f_persona-ce_actividad.
      MOVE '' TO wa_f_persona-nom_persona.
      MOVE '' TO wa_f_persona-observa.
      MOVE '' TO wa_f_persona-id_padron.
      MOVE '' TO wa_f_persona-fe_naci.

* constructora
      CLEAR: wa_name1, wa_name2.
      SELECT SINGLE mc_name1
             mc_name2
        INTO (wa_name1 , wa_name2 )
        FROM but000
        WHERE partner EQ wa_zvdarl-bp_constructora.
      CONCATENATE  wa_name1 wa_name2 INTO wa_f_persona-nom_persona.

      CLEAR wa_string.
      CONCATENATE wa_f_persona-id_persona
                  wa_f_persona-tg_identi
                  wa_f_persona-te_ident
                  wa_f_persona-tg_nivel
                  wa_f_persona-te_nivel
                  wa_f_persona-tg_genero
                  wa_f_persona-te_genero
                  wa_f_persona-tg_estcivil
                  wa_f_persona-te_estcivil
                  wa_f_persona-cg_actividad
                  wa_f_persona-ce_actividad
                  wa_f_persona-nom_persona
                  wa_f_persona-observa
                  wa_f_persona-id_padron
                  wa_f_persona-fe_naci
           INTO wa_string
           SEPARATED BY '|'.
      CONCATENATE wa_string
                  '|'
             INTO wa_string.
      IF  wa_f_persona-nom_persona IS NOT INITIAL.

        APPEND wa_string TO ts_f_personas.
      ENDIF.
    ENDIF.
*    ENDIF.
  ENDLOOP.



  PERFORM f_exportar_datos TABLES ts_f_personas USING 'Personas'.

ENDFORM.                    " F_CREAR_PERSONAS

*&---------------------------------------------------------------------*
*&      Form  f_exportar_datos
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->T_DATOS    text
*      -->W_NOMBRE   text
*----------------------------------------------------------------------*
FORM f_exportar_datos TABLES t_datos USING w_nombre .

  DATA ruta TYPE string.

  CONCATENATE gd_path '\' w_nombre '.txt' INTO ruta.

  IF sy-batch EQ 'X'.


    DATA: e_file LIKE rlgrap-filename.

    e_file = ruta.

    OPEN DATASET  e_file FOR OUTPUT IN TEXT MODE ENCODING DEFAULT .

    FIELD-SYMBOLS <fs_datos> TYPE string.

    UNASSIGN <fs_datos>.

    LOOP AT t_datos ASSIGNING <fs_datos>.

      TRANSFER <fs_datos> TO e_file.

    ENDLOOP.

    CLOSE DATASET e_file.



  ELSE .

    CALL FUNCTION 'GUI_DOWNLOAD'
      EXPORTING
*       BIN_FILESIZE          =
        filename              = ruta
        filetype              = 'ASC'
*       APPEND                = ' '
        write_field_separator = '-'
      TABLES
        data_tab              = t_datos.
  ENDIF.

  IF sy-subrc <> 0.
    MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
  ENDIF.


ENDFORM.                    " F_EXPORTAR_DATOS
*&---------------------------------------------------------------------*
*&      Form  F_CREAR_PROFESIO
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f_crear_profesio .

  DATA: lv_idnumber TYPE but0id-idnumber.

  FIELD-SYMBOLS: <fs_bps> LIKE LINE OF ts_profe_bps.

  IF ts_profe_bps IS NOT INITIAL.
    SORT ts_profe_bps BY partner.
    DELETE ADJACENT DUPLICATES FROM ts_profe_bps COMPARING partner .

    SELECT t2~grp
           t4~frt
           t6~grp
           t7~grp
           name_last
           name_lst2
           name_first
           name_org1
           t1~type
           t1~partner
      FROM but000 AS t1
       LEFT JOIN bp3010 AS t2
      ON  t1~partner EQ t2~partner AND t2~grp_typ EQ '905' "Profesional
       LEFT JOIN bp3010 AS t4
      ON t1~partner EQ t4~partner AND t4~grp_typ EQ '906' " Número de Carnet
       LEFT JOIN bp3010 AS t6
      ON t1~partner EQ t6~partner AND t6~grp_typ EQ '909' "SUGEF
       LEFT JOIN bp3010 AS t7
      ON t1~partner EQ t7~partner AND t7~grp_typ EQ '910' " Estado SUGEF
      INNER JOIN but100 AS t5
        ON t1~partner EQ t5~partner
      INTO TABLE ts_profesios
      WHERE
           t5~rltyp EQ 'ZR0009'       .

*** seleccion de tipo de profesionales de banhvi
    SELECT cod_sap
           cod_banhvi
      FROM zbp001eqtipoprof
      INTO TABLE ts_tipoprofes.


    UNASSIGN <fs_profesio>.
    REFRESH ts_f_profesios.



    SORT: ts_profesios BY partner,
          ts_profe_bps BY partner.

    LOOP AT ts_profe_bps ASSIGNING <fs_bps>.

      READ TABLE ts_profesios ASSIGNING <fs_profesio> WITH KEY partner = <fs_bps>-partner BINARY SEARCH.
      IF ( sy-subrc = 0 AND <fs_profesio> IS ASSIGNED ).

        CLEAR wa_f_profesio.
        MOVE: '2005'   TO   wa_f_profesio-tg_profe.
        MOVE: '4128'   TO   wa_f_profesio-tg_estado_sugef .
        MOVE 'N' TO wa_f_profesio-ind_sugef.
        MOVE 'DESI' TO wa_f_profesio-te_estado_sugef.
        IF <fs_profesio>-ind_sugef EQ '001'. MOVE 'S' TO wa_f_profesio-ind_sugef. ENDIF.

        CASE  <fs_profesio>-te_estado_sugef.
          WHEN '1'.
            MOVE 'DESI' TO wa_f_profesio-te_estado_sugef.
          WHEN '2'.
            MOVE 'INSC' TO wa_f_profesio-te_estado_sugef.
          WHEN '3'.
            MOVE 'REVO' TO wa_f_profesio-te_estado_sugef.
          WHEN '4'.
            MOVE 'SUSP' TO wa_f_profesio-te_estado_sugef.
        ENDCASE.
        SELECT idnumber
          INTO  lv_idnumber
          FROM  but0id
          WHERE partner EQ <fs_profesio>-partner.
        ENDSELECT.

        MOVE lv_idnumber TO  wa_f_profesio-id_profe.
        MOVE lv_idnumber TO  wa_f_profesio-id_profecarnet.


* codigo de profesion
        CLEAR wa_tipprofesio.
        READ TABLE ts_tipoprofes
         INTO  wa_tipprofesio
         WITH KEY cod_sap  = <fs_profesio>-te_profe.

        MOVE wa_tipprofesio-cod_banhvi TO  wa_f_profesio-te_profe .

        CLEAR wa_string.

        CONCATENATE
                    wa_f_profesio-id_profe
                    wa_f_profesio-ind_sugef
                    wa_f_profesio-tg_estado_sugef
                    wa_f_profesio-te_estado_sugef
                    wa_f_profesio-tg_profe
                    wa_f_profesio-te_profe
                    wa_f_profesio-id_profecarnet

               INTO wa_string
               SEPARATED BY '|'.

        CONCATENATE wa_string
                    '|'
               INTO wa_string .
        APPEND wa_string TO ts_f_profesios.

      ENDIF.
    ENDLOOP.

    UNASSIGN <fs_operacion>.
    LOOP AT ts_operaciones ASSIGNING <fs_operacion>.

      CLEAR wa_zvdarl.
      SELECT SINGLE *
    FROM zvdarl
    INTO wa_zvdarl
    WHERE bukrs EQ <fs_operacion>-bukrs
      AND ranl  EQ <fs_operacion>-ranl.

      IF sy-subrc EQ 0.
        CLEAR wa_f_profesio.
        MOVE: '2005'   TO   wa_f_profesio-tg_profe.
        MOVE: '4128'   TO   wa_f_profesio-tg_estado_sugef .
        MOVE 'N' TO wa_f_profesio-ind_sugef.
        MOVE 'DESI' TO wa_f_profesio-te_estado_sugef.
        MOVE 'S' TO wa_f_profesio-ind_sugef.
        MOVE 'C' TO wa_f_profesio-te_profe.
        MOVE wa_zvdarl-id_constructora TO lv_idnumber.
        MOVE lv_idnumber TO  wa_f_profesio-id_profe.
        MOVE lv_idnumber TO  wa_f_profesio-id_profecarnet.

        CLEAR wa_string.
        CONCATENATE
                    wa_f_profesio-id_profe
                    wa_f_profesio-ind_sugef
                    wa_f_profesio-tg_estado_sugef
                    wa_f_profesio-te_estado_sugef
                    wa_f_profesio-tg_profe
                    wa_f_profesio-te_profe
                    wa_f_profesio-id_profecarnet
               INTO wa_string
               SEPARATED BY '|'.

        IF wa_zvdarl-bp_constructora IS NOT INITIAL.
          CONCATENATE wa_string
                      '|'
                 INTO wa_string .
          APPEND wa_string TO ts_f_profesios.
        ENDIF.

      ENDIF.
    ENDLOOP.



  ENDIF.

  PERFORM f_exportar_datos TABLES ts_f_profesios USING 'Profesio'.

ENDFORM.                    " F_CREAR_PROFESIO
*&---------------------------------------------------------------------*
*&      Form  F_CREAR_ESTADOS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f_crear_estados .

  UNASSIGN <fs_alv>.
  REFRESH ts_f_estados.
  DATA: wa_caso TYPE string.

*      seleccionar los parametros de casos
  REFRESH ts_parambanhvi.

  SELECT *
    INTO TABLE ts_parambanhvi
    FROM zparambanhvi
    WHERE tipo IN ('ESTADOS' , 'TODOS') .

*      VALORES FIJOS DE ZPARAMBANHVI
  CLEAR: wa_f_estado, wa_caso.

* NUMERO DE ENTIDAD
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'TODOS' campo_fcc = 'NUM_ENTIDAD'.
  IF sy-subrc EQ 0.
    wa_caso = <fs_parambanhvi>-valor .
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'ESTADOS'.
    wa_log-descrip =  text-002.
    APPEND wa_log TO ts_log.
  ENDIF.

* numero de agencia, concatenado con num_entidad
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'TODOS' campo_fcc = 'NUM_AGENCIA'.
  IF sy-subrc EQ 0.
    CONCATENATE wa_caso
                <fs_parambanhvi>-valor
           INTO wa_caso .
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'ESTADOS'.
    wa_log-descrip = text-003.
    APPEND wa_log TO ts_log.
  ENDIF.

  LOOP AT ts_alv ASSIGNING <fs_alv> WHERE select EQ 'X'.

*    grabar con valor convertible numero de prestamo
    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
      EXPORTING
        input  = <fs_alv>-ranl
      IMPORTING
        output = wa_f_estado-num_caso.

    PERFORM f_elimina_pos_2_3 CHANGING wa_f_estado-num_caso.
*     NUM CASO, wa_caso se concateno con num_entidad y num_agencia
    CONCATENATE  wa_f_estado-num_caso
                 wa_caso
            INTO wa_f_estado-num_caso.

* NUM_LINEA
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY campo_fcc = 'NUM_LINEA'.

    IF sy-subrc EQ 0.
      wa_f_estado-num_linea = <fs_parambanhvi>-valor.
    ELSE.
      CLEAR wa_log.
      wa_log-archi = 'ESTADOS'.
      wa_log-descrip = text-081.
      APPEND wa_log TO ts_log.
    ENDIF.

* TG_ESTADO_CASO
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY campo_fcc = 'TG_ESTADO_CASO'.

    IF sy-subrc EQ 0.
      wa_f_estado-tg_estado_caso = <fs_parambanhvi>-valor.
    ELSE.
      CLEAR wa_log.
      wa_log-archi = 'ESTADOS'.
      wa_log-descrip = text-082.
      APPEND wa_log TO ts_log.
    ENDIF.
* TE_ESTADO_CASO
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY campo_fcc = 'TE_ESTADO_CASO'.

    IF sy-subrc EQ 0.
      wa_f_estado-te_estado_caso = <fs_parambanhvi>-valor.
    ELSE.
      CLEAR wa_log.
      wa_log-archi = 'ESTADOS'.
      wa_log-descrip = text-083.
      APPEND wa_log TO ts_log.
    ENDIF.

    CONCATENATE <fs_alv>-derf+6(2) <fs_alv>-derf+4(2) <fs_alv>-derf+0(4) INTO wa_f_estado-fech_est.

    CLEAR wa_string.
    CONCATENATE wa_f_estado-num_caso
                wa_f_estado-num_linea
                wa_f_estado-tg_estado_caso
                wa_f_estado-te_estado_caso
                wa_f_estado-fech_est
           INTO wa_string
           SEPARATED BY '|'.
    CONCATENATE wa_string
                '|'
          INTO wa_string.

    APPEND wa_string TO ts_f_estados.

  ENDLOOP.

  PERFORM f_exportar_datos TABLES ts_f_estados USING 'Estados'.

ENDFORM.                    " F_CREAR_ESTADOS
*&---------------------------------------------------------------------*
*&      Form  F_CREAR_CASOS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f_crear_casos .

  DATA: wa_caso TYPE string,
        lv_precario TYPE string.

  DATA: wa_estrato(5) TYPE p DECIMALS 2.
*  data: wa_mto_ingr_nucl type string,
*        wa_mto_deud_nucl type string,
*        wa_id_estrato type string,
*        wa_id_anal_enti type string.

  REFRESH: ts_casos,
           ts_f_casos.

*--------------------------------------------------------------------*

* *  seleccionar datos
  SELECT t1~cod_banhvi "proposito
         t2~postulacion
         t3~cod_banhvi  " programa fin
         t4~cod_banhvi  "te garantia
         t7~transpzone  "
         t8~ranl
         t9~idnumber  " cedula
         t10~amnt   " ingreso nucleo
         t13~amnt   " deudas nucleo
         t8~zzestrato
         t11~grp  " te ingeniero entiedad
         t14~partner  " id ing entidad
         t8~zzanalista
         t8~derf
         t8~gsart
         t7~street
         t8~zzbonoant
         t8~zznombre
    FROM vdarl AS t8
    LEFT JOIN zbp005eqpropos AS t1
    ON t8~zzproposito EQ t1~cod_sap
    LEFT JOIN zproyectos AS t2
     ON t8~zzproyecto EQ t2~zcodproyecto
    LEFT JOIN zbp006eqprogram AS t3
     ON t8~zzprograma EQ t3~cod_sap
    LEFT JOIN but020 AS t6
     ON t8~rdarnehm EQ t6~partner
    INNER JOIN adrc AS t7
     ON t6~addrnumber EQ t7~addrnumber
    INNER JOIN but0id AS t9
    ON t8~rdarnehm EQ t9~partner
    LEFT JOIN bp3010 AS t11    " TE INGENIERO ENTIDAD
    ON t8~zzfiscal EQ t11~partner " zzfiscal
       AND t11~grp_typ EQ '905'
    LEFT JOIN bp3010 AS t14   " ID INGENIERO ENTIDAD
    ON t8~zzfiscal EQ t14~partner
       AND t14~grp_typ EQ '906'
    LEFT JOIN bp3100 AS t10
    ON t8~rdarnehm EQ t10~partner
       AND t10~addtype EQ '09'
       AND t10~data_type EQ '01'
    LEFT JOIN zcmfinangarant AS t12
     ON t8~ranl EQ t12~idvaloper
    INNER JOIN zcmgarantia AS t5
      ON t12~consecutivo EQ t5~consecutivo
    INNER JOIN zcmtipmitriesg AS t4
    ON t5~tipgar EQ t4~tipgar AND t5~tipmitriesg EQ t4~codmitriesg
    LEFT JOIN bp3100 AS t13
    ON t8~rdarnehm EQ t13~partner
       AND t13~addtype EQ '09'
       AND t13~data_type EQ '04'
    INTO TABLE ts_casos
    FOR ALL ENTRIES IN ts_ranl
          WHERE t8~ranl EQ ts_ranl-ranl
          AND t8~bukrs EQ ts_ranl-bukrs.


** *  seleccionar datos
*  SELECT t1~cod_banhvi "proposito
*         t2~postulacion
*         t3~cod_banhvi  " programa fin
*         t4~cod_banhvi  "te garantia
*         t7~transpzone  "
*         t8~ranl
*         t9~idnumber  " cedula
*         t10~amnt   " ingreso nucleo
*         t13~amnt   " deudas nucleo
*         t8~zzestrato
*         t11~grp  " te ingeniero entiedad
*         t14~partner  " id ing entidad
*         t8~zzanalista
*         t8~derf
*         t8~gsart
*         t7~street
*         t8~zzbonoant
*         t8~zznombre
*    FROM vdarl AS t8
*    LEFT JOIN zbp005eqpropos AS t1
*    ON t8~zzproposito EQ t1~cod_sap
*    LEFT JOIN zproyectos AS t2
*     ON t8~zzproyecto EQ t2~zcodproyecto
*    LEFT JOIN zbp006eqprogram AS t3
*     ON t8~zzprograma EQ t3~cod_sap
*    LEFT JOIN but020 AS t6
*     ON t8~zzfiscal EQ t6~partner
*    INNER JOIN adrc AS t7
*     ON t6~addrnumber EQ t7~addrnumber
*    INNER JOIN but0id AS t9
*    ON t8~zzfiscal EQ t9~partner
*    LEFT JOIN bp3010 AS t11    " TE INGENIERO ENTIDAD
*    ON t8~zzfiscal EQ t11~partner " zzfiscal
*       AND t11~grp_typ EQ '905'
*    LEFT JOIN bp3010 AS t14   " ID INGENIERO ENTIDAD
*    ON t8~zzfiscal EQ t14~partner
*       AND t14~grp_typ EQ '906'
*    LEFT JOIN bp3100 AS t10
*    ON t8~zzfiscal EQ t10~partner
*       AND t10~addtype EQ '09'
*       AND t10~data_type EQ '01'
*    LEFT JOIN zcmfinangarant AS t12
*     ON t8~ranl EQ t12~idvaloper
*    INNER JOIN zcmgarantia AS t5
*      ON t12~consecutivo EQ t5~consecutivo
*    INNER JOIN zcmtipmitriesg AS t4
*    ON t5~tipgar EQ t4~tipgar AND t5~tipmitriesg EQ t4~codmitriesg
*    LEFT JOIN bp3100 AS t13
*    ON t8~zzfiscal EQ t13~partner
*       AND t13~addtype EQ '09'
*       AND t13~data_type EQ '04'
*    INTO TABLE ts_casos
*    FOR ALL ENTRIES IN ts_ranl
*          WHERE t8~ranl EQ ts_ranl-ranl
*          AND t8~bukrs EQ ts_ranl-bukrs.

*--------------------------------------------------------------------*

  IF sy-subrc EQ 0.
*      seleccionar los parametros de casos
    REFRESH ts_parambanhvi.

    SELECT *
      INTO TABLE ts_parambanhvi
      FROM zparambanhvi
      WHERE tipo IN  ('TODOS' , 'CASOS'  ) .

*      VALORES FIJOS DE ZPARAMBANHVI
    CLEAR: wa_f_caso, wa_caso.

* NUMERO DE ENTIDAD
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'TODOS' campo_fcc = 'NUM_ENTIDAD'.
    IF sy-subrc EQ 0.
      wa_caso = <fs_parambanhvi>-valor .
      wa_f_caso-num_entidad = <fs_parambanhvi>-valor.
    ENDIF.

* numero de agencia
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'TODOS' campo_fcc = 'NUM_AGENCIA'.
    IF sy-subrc EQ 0.
      CONCATENATE wa_caso
                  <fs_parambanhvi>-valor
             INTO wa_caso .
    ENDIF.
** TG PRIORIDAD
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'CASOS' campo_fcc = 'TG_PRIORIDAD'.
    IF sy-subrc EQ 0.
      wa_f_caso-tg_prioridad = <fs_parambanhvi>-valor.
    ENDIF.
** TE PRIORIDAD
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'CASOS' campo_fcc = 'TE_PRIORIDAD'.
    IF sy-subrc EQ 0.
      wa_f_caso-te_prioridad = <fs_parambanhvi>-valor.
    ENDIF.
*      TG SOLICITUD
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'CASOS' campo_fcc = 'TG_SOLICITUD'.
    IF sy-subrc EQ 0.
      wa_f_caso-tg_solicitud = <fs_parambanhvi>-valor.
    ENDIF.
**   TE SOLICITUD
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'CASOS' campo_fcc = 'TE_SOLICITUD'.
    IF sy-subrc EQ 0.
      wa_f_caso-te_solicitud = <fs_parambanhvi>-valor.
    ENDIF.
*      TG PROPOSITO
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'CASOS' campo_fcc = 'TG_PROPOSITO'.
    IF sy-subrc EQ 0.
      wa_f_caso-tg_proposito = <fs_parambanhvi>-valor.
    ENDIF.
*      TG POSTULACION
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'CASOS' campo_fcc = 'TG_POSTULACION'.
    IF sy-subrc EQ 0.
      wa_f_caso-tg_postulacion = <fs_parambanhvi>-valor.
    ENDIF.
*    TG PROGRAMA FIN
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'CASOS' campo_fcc = 'TG_PROGRAMA_FIN'.
    IF sy-subrc EQ 0.
      wa_f_caso-tg_programa_fin = <fs_parambanhvi>-valor.
    ENDIF.
*     TG ESTADO CASO
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'CASOS' campo_fcc = 'TG_ESTADO_CASO'.
    IF sy-subrc EQ 0.
      wa_f_caso-tg_estado_caso = <fs_parambanhvi>-valor.
    ENDIF.
*     TE ESTADO CASO
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'CASOS' campo_fcc = 'TE_ESTADO_CASO'.
    IF sy-subrc EQ 0.
      wa_f_caso-te_estado_caso = <fs_parambanhvi>-valor.
    ENDIF.
*     TG GARANTIA
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'CASOS' campo_fcc = 'TG_GARANTIA'.
    IF sy-subrc EQ 0.
      wa_f_caso-tg_garantia  = <fs_parambanhvi>-valor.
    ENDIF.
*    CG APROBACION ENTIDAD
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'CASOS' campo_fcc = 'CG_APROBACION_ENTIDAD'.
    IF sy-subrc EQ 0.
      wa_f_caso-cg_aprob_entid = <fs_parambanhvi>-valor.
    ENDIF.
*     TG INGENIERO ENTIDAD
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'CASOS' campo_fcc = 'TG_INGENIERO_ENTIDAD'.
    IF sy-subrc EQ 0.
      wa_f_caso-tg_ing_enti = <fs_parambanhvi>-valor.
    ENDIF.
*     NUM FUENTE FONDO
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'CASOS' campo_fcc = 'NUM_FUENTE_FONDO'.
    IF sy-subrc EQ 0.
      wa_f_caso-num_fuent_fond = <fs_parambanhvi>-valor.
    ENDIF.
*     TG CONTADOR ENTIDAD
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'CASOS' campo_fcc = 'TG_CONTADOR_ENTIDAD'.
    IF sy-subrc EQ 0.
      wa_f_caso-tg_cont_enti = <fs_parambanhvi>-valor.
    ENDIF.
*     TE CONTADOR ENTIDAD
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'CASOS' campo_fcc = 'TE_CONTADOR_ENTIDAD'.
    IF sy-subrc EQ 0.
      wa_f_caso-te_cont_enti = <fs_parambanhvi>-valor.
    ENDIF.
*     ID CONTADOR ENTIDAD
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'CASOS' campo_fcc = 'ID_CONTADOR_ENTIDAD'.
    IF sy-subrc EQ 0.
      wa_f_caso-id_cont_enti = <fs_parambanhvi>-valor.
    ENDIF.
*     TG ANALISTA  ENTIDAD
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'CASOS' campo_fcc = 'TG_ANALISTA_ENTIDAD'.
    IF sy-subrc EQ 0.
      wa_f_caso-tg_anal_enti = <fs_parambanhvi>-valor.
    ENDIF.
*     TE ANALISTA ENTIDAD
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'CASOS' campo_fcc = 'TE_ANALISTA_ENTIDAD'.
    IF sy-subrc EQ 0.
      wa_f_caso-te_anal_enti = <fs_parambanhvi>-valor.
    ENDIF.
*      IND SELECCIONA POBLACION
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'CASOS' campo_fcc = 'IND_SELECCIONA_POBLACION'.
    IF sy-subrc EQ 0.
      wa_f_caso-ind_sele_pobla = <fs_parambanhvi>-valor.
    ENDIF.
*     NUM PARAM
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'CASOS' campo_fcc = 'NUM_PARAM'.
    IF sy-subrc EQ 0.
      wa_f_caso-num_param = <fs_parambanhvi>-valor.
    ENDIF.

*     CE_APROBACION_ENTIDAD
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'CASOS' campo_fcc = 'CE_APROBACION_ENTIDAD'.
    IF sy-subrc EQ 0.
      wa_f_caso-ce_aprob_enti = <fs_parambanhvi>-valor.
    ENDIF.

*     PRG AVANCEMOS
    wa_f_caso-prg_avancem = 'N'.


    UNASSIGN <fs_caso>.

    DATA: cont TYPE i, zcont(3).
    cont = 1.

    LOOP AT ts_casos ASSIGNING <fs_caso>.

*     NUM CASO, wa_caso se concateno con num_entidad y num_agencia
*    grabar con valor convertible numero de prestamo
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
        EXPORTING
          input  = <fs_caso>-ranl
        IMPORTING
          output = wa_f_caso-num_caso.
      PERFORM f_elimina_pos_2_3 CHANGING wa_f_caso-num_caso.

      CONCATENATE  wa_f_caso-num_caso
                   wa_caso
              INTO wa_f_caso-num_caso.
*     TE PROPOSITO
      wa_f_caso-te_proposito = <fs_caso>-te_proposito.
*     TE_POSTULACION
      IF <fs_caso>-gsart EQ 'ZPI'.
        wa_f_caso-te_postulacion = <fs_caso>-te_postulacion.
      ELSE.
        wa_f_caso-te_postulacion = 'SI'         .
      ENDIF.
*     TE PROGRAMA FIN
      wa_f_caso-te_programa_fin = <fs_caso>-te_programa_fin.
*     TE GARANTIA
      wa_f_caso-te_garantia = <fs_caso>-te_garantia.
*     NUM PROVINCIA
      wa_f_caso-num_provincia = <fs_caso>-transpzone+0(1).
*     NUM CANTON
      wa_f_caso-num_canton = <fs_caso>-transpzone+1(2).
*     NUM DISTRITO
      wa_f_caso-num_distrito = <fs_caso>-transpzone+3(2).
*     NUM SOLICITUD

      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
        EXPORTING
          input  = <fs_caso>-ranl
        IMPORTING
          output = wa_f_caso-num_solicitud.

*      wa_f_caso-num_solicitud = <fs_caso>-ranl.
*     ID PERSONA CABEZA
      wa_f_caso-id_person_head = <fs_caso>-cedula.
*     MTO INGRESOS NUCLEO
      wa_f_caso-mto_ingr_nucl = <fs_caso>-amnt_ig.
*     MTO DEUDAS NUCLEO
      wa_f_caso-mto_deud_nucl = <fs_caso>-amnt_de.
*     ID ESTRATO
      wa_estrato = <fs_caso>-id_estrato.
      wa_f_caso-id_estrato = wa_estrato. "<fs_caso>-id_estrato.
*     TE INGENIERO ENTIDAD


* Tipo Profesional

      SELECT cod_sap
             cod_banhvi
        FROM zbp001eqtipoprof
        INTO TABLE ts_tipoprofes.

      UNASSIGN <fs_profesio>.
      REFRESH ts_f_profesios.
      SORT: ts_profesios BY partner,
            ts_profe_bps BY partner.
* codigo de profesion
      CLEAR wa_tipprofesio.
      READ TABLE ts_tipoprofes
       INTO  wa_tipprofesio
       WITH KEY cod_sap  = <fs_caso>-te_ing_enti.

      MOVE wa_tipprofesio-cod_banhvi TO  wa_f_caso-te_ing_enti  .
      MOVE    'I'  TO  wa_f_caso-te_ing_enti  .
* Fin tipo profesional





      DATA: li_number LIKE but0id-idnumber.
      CLEAR li_number.
      IF <fs_caso>-id_ing_enti IS NOT INITIAL.
        SELECT idnumber
          INTO li_number
           FROM but0id
           WHERE partner = <fs_caso>-id_ing_enti.
          MOVE li_number TO wa_f_caso-id_ing_enti.
        ENDSELECT.
      ENDIF.


*    ID ANALISTA ENTIDAD
      CLEAR li_number.
      IF <fs_caso>-te_anal_enti IS NOT INITIAL.
        SELECT idnumber
          INTO li_number
           FROM but0id
           WHERE partner = <fs_caso>-te_anal_enti.
          MOVE li_number TO wa_f_caso-id_anal_enti.
        ENDSELECT.
      ENDIF.

*   FEC ANALISTA ENTIDAD
*RQ0001716. V2 – MIGRACIÓN DE DATOS DEL BANHVI
*o  Los siguientes campos deberán de contar con la fecha en que se generó el documento
*  Fecha Analista Entidad (41)
*  Fecha aprobación Entidad (43)
*  Fecha firma Solicitante (45)
      CONCATENATE sy-datum+6(2)  sy-datum+4(2)  sy-datum+0(4)
            INTO wa_f_caso-fec_ana_enti .
      CONCATENATE sy-datum+6(2)  sy-datum+4(2)  sy-datum+0(4)
           INTO wa_f_caso-fec_apro_enti .
      CONCATENATE sy-datum+6(2)  sy-datum+4(2)  sy-datum+0(4)
           INTO wa_f_caso-fec_firm_soli .
*      IF  <fs_caso>-fec_ana_enti IS INITIAL.
*        wa_f_caso-fec_ana_enti = ''.
*      ELSE.
*        CONCATENATE <fs_caso>-fec_ana_enti+6(2)  <fs_caso>-fec_ana_enti+4(2)  <fs_caso>-fec_ana_enti+0(4)
*               INTO wa_f_caso-fec_ana_enti .
*        wa_f_caso-fec_ana_enti = <fs_caso>-fec_ana_enti.
*      ENDIF.
*    FEC APROBACION ENTIDAD
*      IF <fs_caso>-fec_ana_enti IS INITIAL.
*        wa_f_caso-fec_apro_enti = ''.
*      ELSE.
*        CONCATENATE <fs_caso>-fec_ana_enti+6(2) <fs_caso>-fec_ana_enti+4(2) <fs_caso>-fec_ana_enti+0(4)
*        INTO wa_f_caso-fec_apro_enti.
*      ENDIF.
*    FEC FIRMA SOLICITANTE
*      IF <fs_caso>-fec_ana_enti IS INITIAL.
*        wa_f_caso-fec_firm_soli = ''.
*      ELSE.
*        CONCATENATE <fs_caso>-fec_ana_enti+6(2) <fs_caso>-fec_ana_enti+4(2) <fs_caso>-fec_ana_enti+0(4)
*        INTO wa_f_caso-fec_firm_soli.

*      wa_f_caso-fec_firm_soli = <fs_caso>-fec_ana_enti.
*      ENDIF.
*    DES DIRECCION EXACTA
      wa_f_caso-des_dir_exact = <fs_caso>-des_dir_exact.

      CLEAR wa_string.

** FECHAS VACIDAS
*     FEC_FORMALIZACION_ENTIDAD
      wa_f_caso-fec_form_enti = ''.
*     FEC_PRESENTACION_FORMALIZACION
      wa_f_caso-fec_pres_form = ''.
*     FEC_INSPECCION
      wa_f_caso-fec_inspeccion = ''.
*     FEC_REVISA_RECEPCION
      wa_f_caso-fec_rev_recep = ''.
      wa_f_caso-zzprecario    = ''.

*--------------------------------------------------------------------*
*FMADRIGAL DEVK920123

      SELECT SINGLE zprecario
        INTO lv_precario
        FROM zprecarios
       WHERE nombre = <fs_caso>-zznombre.

      IF sy-subrc = 0.
        lv_precario = lv_precario+2.
      ELSE.
        CLEAR lv_precario.
      ENDIF.

*      SELECT zprecario
*        INTO wa_f_caso-zzprecario
*        FROM zprecarios
*        WHERE nombre EQ <fs_caso>-zznombre.
*      ENDSELECT.

      wa_f_caso-zzbonoant = <fs_caso>-zzbonoant.
*      wa_f_caso-prg_avancem  = ' '.
      CONCATENATE
                    wa_f_caso-num_caso

                    wa_f_caso-num_entidad

                    wa_f_caso-tg_prioridad

                    wa_f_caso-te_prioridad

                    wa_f_caso-tg_solicitud

                    wa_f_caso-te_solicitud

                    wa_f_caso-tg_proposito

                    wa_f_caso-te_proposito

                    wa_f_caso-tg_postulacion

                    wa_f_caso-te_postulacion

                    wa_f_caso-tg_programa_fin

                    wa_f_caso-te_programa_fin

                    wa_f_caso-tg_estado_caso

                    wa_f_caso-te_estado_caso

                    wa_f_caso-tg_garantia

                    wa_f_caso-te_garantia

                    wa_f_caso-num_provincia

                    wa_f_caso-num_canton

                    wa_f_caso-num_distrito

                    wa_f_caso-num_solicitud

                    wa_f_caso-id_person_head

                    wa_f_caso-mto_ingr_nucl

                    wa_f_caso-cg_aprob_entid

                    wa_f_caso-mto_deud_nucl

                    wa_f_caso-ce_aprob_enti

                    wa_f_caso-id_estrato

                    wa_f_caso-tg_ing_enti

                    wa_f_caso-te_ing_enti

                    wa_f_caso-num_fuent_fond

                    wa_f_caso-id_ing_enti

                    wa_f_caso-tg_cont_enti

                    wa_f_caso-te_cont_enti

                    wa_f_caso-id_cont_enti

                    wa_f_caso-tg_anal_enti

                    wa_f_caso-te_anal_enti

                    wa_f_caso-id_anal_enti

                    wa_f_caso-ind_sele_pobla

                    wa_f_caso-num_proyecto
*o  Se debe de agregar en la posición 39 en el documento Casos, el número de bono respectivo al ítem anterior. (ZCML01)
                    wa_f_caso-zzbonoant
*                      wa_f_caso-num_caso_ant

                    wa_f_caso-num_asie_gen

                    wa_f_caso-fec_ana_enti

                    wa_f_caso-fec_form_enti

                    wa_f_caso-fec_apro_enti

                    wa_f_caso-fec_pres_form

                    wa_f_caso-fec_firm_soli

                    wa_f_caso-fec_inspeccion

                    wa_f_caso-fec_rev_recep

                    wa_f_caso-des_dir_exact

                    wa_f_caso-cont_muestra

                    wa_f_caso-num_param

                    wa_f_caso-cant_aulas

                    wa_f_caso-mto_gast_pia

                    wa_f_caso-prg_avancem

                    wa_f_caso-vacio

                    lv_precario
                    "wa_f_caso-zzprecario

                    wa_f_caso-vacio
             INTO wa_string
             SEPARATED BY '|'.


      WRITE cont TO zcont.
      CONCATENATE wa_string
            '|'  INTO wa_string.

*        write cont to zcont.
*        CONCATENATE wa_string
*              '|' '-' zcont
*        INTO wa_string.
*          cont =  cont + 1.

      APPEND wa_string TO ts_f_casos.

    ENDLOOP.
*--------------------------------------------------------------------*

  ENDIF.

  PERFORM f_exportar_datos TABLES ts_f_casos USING 'Casos'.

ENDFORM.                    " F_CREAR_CASOS
*&---------------------------------------------------------------------*
*&      Form  F_CREAR_OPERACIO
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f_crear_operacio .

  DATA: wa_caso TYPE string,
        wa_ano  TYPE i,
        wa_mes  TYPE i,
        wa_tasa(5) TYPE p DECIMALS 2.

  REFRESH ts_operacio.

  SELECT t1~bukrs
         t1~ranl
         t1~zzbonomax
         t1~zzmontoahorro
         t1~zzmontoaporte
         t1~bzusage
         t1~zzcuotaing
         t2~ammrhy
         t2~pkond
         t3~defsz
         t3~dguel_kk
         t1~zzplazo
         t4~bkond
    FROM   vdarl AS t1
    LEFT JOIN vzzkopo AS t2
    ON t1~bukrs EQ t2~bukrs
     AND t1~ranl EQ t2~rkey1
     AND t2~skoart EQ '0201'
    LEFT JOIN vzzkoko AS t3
    ON t1~bukrs EQ t3~bukrs
     AND t1~ranl EQ t3~rkey1
    LEFT JOIN vzzkopo AS t4
    ON t1~bukrs EQ t4~bukrs
     AND t1~ranl EQ t4~rkey1
      AND t4~skoart EQ '0261'
    INTO TABLE ts_operacio
    FOR ALL ENTRIES IN ts_ranl
    WHERE t1~ranl EQ ts_ranl-ranl
      AND t1~bukrs EQ ts_ranl-bukrs.

  IF sy-subrc EQ 0.

    REFRESH: ts_cuotas,
             ts_vdarl,
             ts_f_operacio.

    SELECT *
      FROM vdarl
      INTO TABLE ts_vdarl
      FOR ALL ENTRIES IN ts_ranl
      WHERE ranl EQ ts_ranl-ranl
        AND bukrs EQ ts_ranl-bukrs.

    CALL FUNCTION 'Z_CASH_FLOW_CONSTRUCT_LOAN'
      TABLES
        ts_vdarl  = ts_vdarl
        ts_cuotas = ts_cuotas.

*      seleccionar los parametros de operacio
    REFRESH ts_parambanhvi.

    SELECT *
      INTO TABLE ts_parambanhvi
      FROM zparambanhvi
      WHERE tipo IN  ('TODOS' , 'OPERACIO'  ) .

*      VALORES FIJOS DE ZPARAMBANHVI
    CLEAR: wa_f_operacio, wa_caso.

* NUMERO DE ENTIDAD
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'TODOS' campo_fcc = 'NUM_ENTIDAD'.
    IF sy-subrc EQ 0.
      wa_caso = <fs_parambanhvi>-valor .
      wa_f_caso-num_entidad = <fs_parambanhvi>-valor.
    ELSE.
      CLEAR wa_log.
      wa_log-archi = 'OPERACIO'.
      wa_log-descrip =  text-002.
      APPEND wa_log TO ts_log.
    ENDIF.

* numero de agencia
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'TODOS' campo_fcc = 'NUM_AGENCIA'.
    IF sy-subrc EQ 0.
      CONCATENATE wa_caso
                  <fs_parambanhvi>-valor
             INTO wa_caso .
    ELSE.
      CLEAR wa_log.
      wa_log-archi = 'OPERACIO'.
      wa_log-descrip = text-003.
      APPEND wa_log TO ts_log.
    ENDIF.

* TG PERIODICIDAD
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'OPERACIO' campo_fcc = 'TG_PERIODICIDAD'.
    IF sy-subrc EQ 0.
      wa_f_operacio-tg_periodici = <fs_parambanhvi>-valor.
    ELSE.
      CLEAR wa_log.
      wa_log-archi = 'OPERACIO'.
      wa_log-descrip = text-004.
      APPEND wa_log TO ts_log.
    ENDIF.
*   TG TIPO CUOTA
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'OPERACIO' campo_fcc = 'TG_TIPO_CUOTA'.
    IF sy-subrc EQ 0.
      wa_f_operacio-tg_tipo_cuota = <fs_parambanhvi>-valor.
    ELSE.
      CLEAR wa_log.
      wa_log-archi = 'OPERACIO'.
      wa_log-descrip = text-005.
      APPEND wa_log TO ts_log.
    ENDIF.
*   TE TIPO CUOTA
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'OPERACIO' campo_fcc = 'TE_TIPO_CUOTA'.
    IF sy-subrc EQ 0.
      wa_f_operacio-te_tipo_cuota = <fs_parambanhvi>-valor.
    ELSE.
      CLEAR wa_log.
      wa_log-archi = 'OPERACIO'.
      wa_log-descrip = text-006.
      APPEND wa_log TO ts_log.
    ENDIF.
*    MTO GIRADO
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'OPERACIO' campo_fcc = 'MTO_GIRADO'.
    IF sy-subrc EQ 0.
      wa_f_operacio-mto_girado = <fs_parambanhvi>-valor.
    ELSE.
      CLEAR wa_log.
      wa_log-archi = 'OPERACIO'.
      wa_log-descrip = text-007.
      APPEND wa_log TO ts_log.
    ENDIF.

*   MTO_INTERES_REMANENTE
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'OPERACIO' campo_fcc = 'MTO_INTERES_REMANENTE'.
    IF sy-subrc EQ 0.
      wa_f_operacio-mto_int_reman = <fs_parambanhvi>-valor.
    ELSE.
      CLEAR wa_log.
      wa_log-archi = 'OPERACIO'.
      wa_log-descrip = text-008.
      APPEND wa_log TO ts_log.
    ENDIF.
*   MTO_COMISION
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'OPERACIO' campo_fcc = 'MTO_COMISION'.
    IF sy-subrc EQ 0.
      wa_f_operacio-mto_comision = <fs_parambanhvi>-valor.
    ELSE.
      CLEAR wa_log.
      wa_log-archi = 'OPERACIO'.
      wa_log-descrip = text-009.
      APPEND wa_log TO ts_log.
    ENDIF.
*   MTO_DEVUELTO
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'OPERACIO' campo_fcc = 'MTO_DEVUELTO'.
    IF sy-subrc EQ 0.
      wa_f_operacio-mto_devuelto = <fs_parambanhvi>-valor.
    ELSE.
      CLEAR wa_log.
      wa_log-archi = 'OPERACIO'.
      wa_log-descrip = text-010.
      APPEND wa_log TO ts_log.
    ENDIF.
*    MTO_HIPOTECA
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'OPERACIO' campo_fcc = 'MTO_HIPOTECA'.
    IF sy-subrc EQ 0.
      wa_f_operacio-mto_hipoteca = <fs_parambanhvi>-valor.
    ELSE.
      CLEAR wa_log.
      wa_log-archi = 'OPERACIO'.
      wa_log-descrip = text-011.
      APPEND wa_log TO ts_log.
    ENDIF.
  ENDIF.

  UNASSIGN <fs_operacio>.
  LOOP AT ts_operacio ASSIGNING <fs_operacio>.

*    grabar con valor convertible numero de prestamo
    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
      EXPORTING
        input  = <fs_operacio>-ranl
      IMPORTING
        output = wa_f_operacio-num_caso.
    PERFORM f_elimina_pos_2_3 CHANGING wa_f_operacio-num_caso.
*     NUM CASO, wa_caso se concateno con num_entidad y num_agencia
    CONCATENATE  wa_f_operacio-num_caso
                 wa_caso
            INTO wa_f_operacio-num_caso.

*   te periodici
    IF <fs_operacio>-ammrhy IS INITIAL.
      CLEAR wa_log.
      wa_log-archi = 'OPERACIO'.
      wa_log-descrip = text-012.
      wa_log-bukrs = <fs_operacio>-bukrs.
      wa_log-ranl = <fs_operacio>-ranl.
      APPEND wa_log TO ts_log.
    ENDIF.


    CASE <fs_operacio>-ammrhy.
      WHEN 12.
        wa_f_operacio-te_periodici = 'A'.
      WHEN 2.
        wa_f_operacio-te_periodici = 'B'.
      WHEN 1 OR '' OR '0'.
        wa_f_operacio-te_periodici = 'M'.
      WHEN 6.
        wa_f_operacio-te_periodici = 'S'.
      WHEN 3.
        wa_f_operacio-te_periodici = 'T' .
      WHEN OTHERS.
        wa_f_operacio-te_periodici = ''.
        CLEAR wa_log.
        wa_log-archi = 'OPERACIO'.
        CONCATENATE <fs_operacio>-ammrhy text-084 INTO wa_log-descrip.
        wa_log-bukrs = <fs_operacio>-bukrs.
        wa_log-ranl = <fs_operacio>-ranl.
        APPEND wa_log TO ts_log.
    ENDCASE.


*   MTO SOLUCION
    wa_f_operacio-mto_solucion = <fs_operacio>-bonomax + <fs_operacio>-montoahorro +
                                 <fs_operacio>-montoaporte + <fs_operacio>-bzusage.
*   PORC_CUOTA_INGRESO
    IF <fs_operacio>-ammrhy IS INITIAL.
      CLEAR wa_log.
      wa_log-archi = 'OPERACIO'.
      wa_log-descrip = text-013.
      wa_log-bukrs = <fs_operacio>-bukrs.
      wa_log-ranl = <fs_operacio>-ranl.
      APPEND wa_log TO ts_log.
    ENDIF.
    wa_f_operacio-porc_cuota_ing = <fs_operacio>-cuotaing.

***     NUM PLAZO
**
**    CALL FUNCTION 'HR_SGPBS_YRS_MTHS_DAYS'
**      EXPORTING
**        BEG_DA              = <fs_operacio>-defsz
**        END_DA              = <fs_operacio>-dguel_kk
**     IMPORTING
***         NO_DAY              =
**       NO_MONTH            =  wa_mes
**       NO_YEAR             = wa_ano
***         NO_CAL_DAY          =
***       EXCEPTIONS
***         DATEINT_ERROR       = 1
***         OTHERS              = 2
**              .
**    IF SY-SUBRC <> 0.
**      clear wa_log.
**      wa_log-archi = 'OPERACIO'.
**      wa_log-descrip = text-014.
**      wa_log-bukrs = <fs_operacio>-bukrs.
**      wa_log-ranl = <fs_operacio>-ranl.
**      APPEND wa_log to ts_log.
**    else.
**
**      wa_f_operacio-num_plazo = wa_ano * 12 + wa_mes.
**    ENDIF.
    wa_f_operacio-num_plazo     = <fs_operacio>-plazo.

*   NUM_TASA_INTERES
    IF <fs_operacio>-pkond IS INITIAL.
      CLEAR wa_log.
      wa_log-archi = 'OPERACIO'.
      wa_log-descrip = text-015.
      wa_log-bukrs = <fs_operacio>-bukrs.
      wa_log-ranl = <fs_operacio>-ranl.
      APPEND wa_log TO ts_log.
    ENDIF.
    wa_tasa = <fs_operacio>-pkond.
    wa_f_operacio-num_tasa_int = wa_tasa. " <fs_operacio>-pkond.

*   NUM CUOTAS y mto_cuota_ini
*    unassign <fs_cuota>.
*    read table ts_cuotas
*    assigning <fs_cuota>
*    with key ranl = <fs_operacio>-ranl.
    wa_f_operacio-mto_cuota_ini =  <fs_operacio>-bkond .

    IF <fs_operacio>-ammrhy NE 0.
      wa_f_operacio-num_cuotas =  <fs_operacio>-plazo / <fs_operacio>-ammrhy. "  <fs_cuota>-bhwhr .
    ELSE.
      wa_f_operacio-num_cuotas = <fs_operacio>-plazo.
      CLEAR wa_log.
      wa_log-archi = 'OPERACIO'.
      wa_log-descrip = text-086.
      wa_log-bukrs = <fs_operacio>-bukrs.
      wa_log-ranl = <fs_operacio>-ranl.
      APPEND wa_log TO ts_log.
    ENDIF.
*   MTO_CREDITO_BASE
    IF <fs_operacio>-bzusage IS INITIAL.
      CLEAR wa_log.
      wa_log-archi = 'OPERACIO'.
      wa_log-descrip = text-017.
      wa_log-bukrs = <fs_operacio>-bukrs.
      wa_log-ranl = <fs_operacio>-ranl.
      APPEND wa_log TO ts_log.
    ENDIF.
    wa_f_operacio-mto_cred_base = <fs_operacio>-bzusage.
*   MTO_APORTE_CLIENTE
    IF <fs_operacio>-montoaporte IS INITIAL.
      CLEAR wa_log.
      wa_log-archi = 'OPERACIO'.
      wa_log-descrip = text-018.
      wa_log-bukrs = <fs_operacio>-bukrs.
      wa_log-ranl = <fs_operacio>-ranl.
      APPEND wa_log TO ts_log.
    ENDIF.
    wa_f_operacio-mto_aporte_cli = <fs_operacio>-montoaporte.
*    MTO_BONO
    IF <fs_operacio>-bonomax IS INITIAL.
      CLEAR wa_log.
      wa_log-archi = 'OPERACIO'.
      wa_log-descrip = text-019.
      wa_log-bukrs = <fs_operacio>-bukrs.
      wa_log-ranl = <fs_operacio>-ranl.
      APPEND wa_log TO ts_log.
    ENDIF.
    wa_f_operacio-mto_bono = <fs_operacio>-bonomax.

*    MTO_REMANENTE
    wa_f_operacio-mto_remanente = 0.

*    FEC_EMISION_BONO
    wa_f_operacio-fec_emision_bo = ''.
*    FEC_PAGO_BONO
    wa_f_operacio-fec_pago_bono = ''.
*    FEC_PAGO_REMANENTE
    wa_f_operacio-fec_pago_reman = ''.

*    MTO_UTIL_REMANENTE
    wa_f_operacio-mto_util_reman = '0'.


    CLEAR wa_string.

    CONCATENATE   wa_f_operacio-num_caso
                  wa_f_operacio-tg_periodici
                  wa_f_operacio-te_periodici
                  wa_f_operacio-tg_tipo_cuota
                  wa_f_operacio-te_tipo_cuota
                  wa_f_operacio-mto_solucion
                  wa_f_operacio-porc_cuota_ing
                  wa_f_operacio-num_plazo
                  wa_f_operacio-num_tasa_int
                  wa_f_operacio-num_cuotas
                  wa_f_operacio-mto_cred_base
                  wa_f_operacio-mto_cuota_ini
                  wa_f_operacio-mto_aporte_cli
                  wa_f_operacio-mto_bono
                  wa_f_operacio-mto_girado
                  wa_f_operacio-mto_remanente
                  wa_f_operacio-mto_int_reman
                  wa_f_operacio-mto_comision
                  wa_f_operacio-mto_devuelto
                  wa_f_operacio-fec_emision_bo
                  wa_f_operacio-fec_pago_bono
                  wa_f_operacio-fec_pago_reman
                  wa_f_operacio-mto_hipoteca
                  wa_f_operacio-mto_util_reman
                  '0'
            INTO wa_string
            SEPARATED BY '|'.

    CONCATENATE wa_string
                '|'
        INTO  wa_string .

    APPEND wa_string TO ts_f_operacio.

  ENDLOOP.


  PERFORM f_exportar_datos TABLES ts_f_operacio USING 'Operacio'.

ENDFORM.                    " F_CREAR_OPERACIO
*&---------------------------------------------------------------------*
*&      Form  F_CREAR_NUCLEOS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f_crear_nucleos .

  DATA: wa_caso TYPE string,
        wa_f001 TYPE i,
         lv_mto_deu_compr TYPE bp3100-amnt.

  REFRESH ts_nucleos.

  SELECT t1~bukrs
         t1~ranl
         t6~te_parentesco
         t1~rdarnehm
         t4~idnumber
         t44~valid_date_to
         t11~natio
         t11~name_last
         t11~name_lst2
         t11~name_first
         t7~grp
         t8~amnt
         t9~amnt
         t3~partner2
         t10~amnt
    FROM vdarl AS t1
    INNER JOIN  but050 AS t2
    ON t2~partner2  EQ  t1~rdarnehm
     INNER JOIN but050 AS t3
    ON t3~partner1 EQ t2~partner1
  LEFT JOIN but0id AS t4
    ON t4~partner EQ t3~partner2
   LEFT JOIN but0id AS t44
    ON t44~partner EQ t3~partner2
     LEFT JOIN but000 AS t11
    ON t11~partner EQ t3~partner2
    LEFT JOIN zbp010eqparentes AS t6
     ON t6~reltyp EQ t3~reltyp
     AND t6~relkind EQ t3~relkind
    LEFT JOIN bp3010 AS t7
     ON t7~partner EQ t3~partner2
    AND t7~grp_typ EQ '903'
    LEFT JOIN bp3100 AS t8
    ON  t8~partner  EQ t3~partner2
     AND t8~addtype EQ '09' AND t8~data_type EQ '01'
    LEFT JOIN bp3100 AS t9
    ON  t9~partner  EQ t3~partner2
     AND t9~addtype EQ '09' AND t9~data_type EQ '04'
       LEFT JOIN bp3100 AS t10
    ON  t10~partner  EQ t3~partner2
     AND t10~addtype EQ '09' AND t10~data_type EQ '02'
    INTO TABLE ts_nucleos
    FOR ALL ENTRIES IN ts_ranl
    WHERE  t2~reltyp EQ 'ZBUR02'
      AND t1~ranl EQ ts_ranl-ranl
      AND t1~bukrs EQ ts_ranl-bukrs
    .


  IF  sy-subrc EQ '0'.

*      seleccionar los parametros de operacio
    REFRESH ts_parambanhvi.

    SELECT *
      INTO TABLE ts_parambanhvi
      FROM zparambanhvi
      WHERE tipo IN  ('TODOS' , 'NUCLEOS'  ) .

*      VALORES FIJOS DE ZPARAMBANHVI
    CLEAR: wa_f_nucleo, wa_caso.

* NUMERO DE ENTIDAD
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'TODOS' campo_fcc = 'NUM_ENTIDAD'.
    IF sy-subrc EQ 0.
      wa_caso = <fs_parambanhvi>-valor .
    ELSE.
      CLEAR wa_log.
      wa_log-archi = 'Nucleos'.
      wa_log-descrip =  text-002.
      APPEND wa_log TO ts_log.
    ENDIF.

* numero de agencia
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'TODOS' campo_fcc = 'NUM_AGENCIA'.
    IF sy-subrc EQ 0.
      CONCATENATE wa_caso
                  <fs_parambanhvi>-valor
             INTO wa_caso .
    ELSE.
      CLEAR wa_log.
      wa_log-archi = 'Nucleos'.
      wa_log-descrip = text-003.
      APPEND wa_log TO ts_log.
    ENDIF.

**  TG PARENTESCO
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'NUCLEOS' campo_fcc = 'TG_PARENTESCO'.
    IF sy-subrc EQ 0.
      wa_f_nucleo-tg_parentesco = <fs_parambanhvi>-valor.
    ELSE.
      CLEAR wa_log.
      wa_log-archi = 'Nucleos'.
      wa_log-descrip = text-021.
      APPEND wa_log TO ts_log.
    ENDIF.

**  TG_ESTADO_PERSONA
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'NUCLEOS' campo_fcc = 'TG_ESTADO_PERSONA'.
    IF sy-subrc EQ 0.
      wa_f_nucleo-tg_est_person = <fs_parambanhvi>-valor.
    ELSE.
      CLEAR wa_log.
      wa_log-archi = 'Nucleos'.
      wa_log-descrip = text-022.
      APPEND wa_log TO ts_log.
    ENDIF.

**  TE_ESTADO_PERSONA
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'NUCLEOS' campo_fcc = 'TE_ESTADO_PERSONA'.
    IF sy-subrc EQ 0.
      wa_f_nucleo-te_est_person = <fs_parambanhvi>-valor.
    ELSE.
      CLEAR wa_log.
      wa_log-archi = 'Nucleos'.
      wa_log-descrip = text-022.
      APPEND wa_log TO ts_log.
    ENDIF.

*RQ0001716. V2 – MIGRACIÓN DE DATOS DEL BANHVI
**  TG_CATEGORIA
    UNASSIGN <fs_parambanhvi>.
    READ TABLE ts_parambanhvi
     ASSIGNING <fs_parambanhvi>
      WITH KEY tipo = 'NUCLEOS' campo_fcc = 'TG_CATEGORIA'.
    IF sy-subrc EQ 0.
      wa_f_nucleo-tg_categoria = <fs_parambanhvi>-valor.
    ELSE.
      CLEAR wa_log.
      wa_log-archi = 'Nucleos'.
      wa_log-descrip = text-095.
      APPEND wa_log TO ts_log.
    ENDIF.





    SORT ts_nucleos BY bukrs ranl te_parentesco.

    UNASSIGN <fs_nucleo>.
    REFRESH ts_f_nucleos .

    LOOP AT ts_nucleos ASSIGNING <fs_nucleo>.
**     validacion de varios jefes de nucleo familiar en BP
      AT NEW ranl.
        CLEAR wa_f001.
      ENDAT.


*RQ0001716. V2 – MIGRACIÓN DE DATOS DEL BANHVI
      wa_f_nucleo-mto_ingresos_netos = <fs_nucleo>-mto_neto .
      wa_f_nucleo-fecha_vencimiento_id = <fs_nucleo>-valid_date_from.
      CONCATENATE wa_f_nucleo-fecha_vencimiento_id+6(2) wa_f_nucleo-fecha_vencimiento_id+4(2) wa_f_nucleo-fecha_vencimiento_id+0(4) INTO wa_f_nucleo-fecha_vencimiento_id .
      IF <fs_nucleo>-valid_date_from IS INITIAL.
        CLEAR wa_f_nucleo-fecha_vencimiento_id.
      ENDIF.

      wa_f_nucleo-terminacion_cedula = ' '.
      wa_f_nucleo-te_pais = <fs_nucleo>-natio.

      IF <fs_nucleo>-te_parentesco EQ 'J' AND <fs_nucleo>-rdarnehm  NE <fs_nucleo>-partner .
        CLEAR wa_log.
        wa_log-archi = 'Nucleos'.
        CONCATENATE text-090
                    <fs_nucleo>-partner
               INTO wa_log-descrip
               SEPARATED BY space.
        wa_log-bukrs = <fs_nucleo>-bukrs.
        wa_log-ranl = <fs_nucleo>-ranl.
        APPEND wa_log TO ts_log.
      ENDIF .
      IF   <fs_nucleo>-te_parentesco EQ 'J' .
        wa_f001 = wa_f001 + 1 .
      ENDIF.

      AT END OF ranl.
        IF wa_f001 GT 1 . " si existe mas de jefe de nucleo
          CLEAR wa_log.
          wa_log-archi = 'Nucleos'.
          CONCATENATE text-091
                      <fs_nucleo>-rdarnehm
                 INTO wa_log-descrip
                 SEPARATED BY space.
          wa_log-bukrs = <fs_nucleo>-bukrs.
          wa_log-ranl = <fs_nucleo>-ranl.
          APPEND wa_log TO ts_log.
        ENDIF.

        IF wa_f001 EQ 0 . " si no existe jefe de nucleo
          CLEAR wa_log.
          wa_log-archi = 'Nucleos'.
          CONCATENATE text-092
                      <fs_nucleo>-rdarnehm
                 INTO wa_log-descrip
                 SEPARATED BY space.
          wa_log-bukrs = <fs_nucleo>-bukrs.
          wa_log-ranl = <fs_nucleo>-ranl.
          APPEND wa_log TO ts_log.
        ENDIF.
      ENDAT.



**    fin de validacion de jefe de nuclero familiar

*     NUM CASO, wa_caso se concateno con num_entidad y num_agencia
*    grabar con valor convertible numero de prestamo
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
        EXPORTING
          input  = <fs_nucleo>-ranl
        IMPORTING
          output = wa_f_nucleo-num_caso.
      PERFORM f_elimina_pos_2_3 CHANGING wa_f_nucleo-num_caso.

      CONCATENATE  wa_f_nucleo-num_caso
                   wa_caso
              INTO wa_f_nucleo-num_caso.


**    ID_PERSONA
      wa_f_nucleo-id_persona = <fs_nucleo>-id_persona.
      CLEAR wa_log.
      IF <fs_nucleo>-id_persona IS INITIAL.
        CLEAR wa_log.
        wa_log-archi = 'Nucleos'.
        CONCATENATE text-024
                    <fs_nucleo>-partner
               INTO wa_log-descrip
               SEPARATED BY space.
        wa_log-bukrs = <fs_nucleo>-bukrs.
        wa_log-ranl = <fs_nucleo>-ranl.
        APPEND wa_log TO ts_log.
      ENDIF.
**     TE_PARENTESCO
      wa_f_nucleo-te_parentesco = <fs_nucleo>-te_parentesco.
      CLEAR wa_log.
      IF <fs_nucleo>-te_parentesco IS INITIAL.
        CLEAR wa_log.
        wa_log-archi = 'Nucleos'.
        CONCATENATE text-025
                    <fs_nucleo>-partner
               INTO wa_log-descrip
               SEPARATED BY space.
*      wa_log-descrip = text-025.
        wa_log-bukrs = <fs_nucleo>-bukrs.
        wa_log-ranl = <fs_nucleo>-ranl.
        APPEND wa_log TO ts_log.
      ENDIF.
**   ID_TIPO_DEUDOR
      IF <fs_nucleo>-te_parentesco EQ 'J'.
        wa_f_nucleo-id_tipo_deu = 'D'.
      ELSE.
        wa_f_nucleo-id_tipo_deu = 'N'.
      ENDIF.

**   IND_IMPEDIMENTO_FISICO
      CASE <fs_nucleo>-ind_impe_fis.
        WHEN '001'.
          wa_f_nucleo-ind_impedi_fi = 'S'.
        WHEN '002'.
          wa_f_nucleo-ind_impedi_fi = 'N'.
        WHEN ''.
          wa_f_nucleo-ind_impedi_fi = 'N'.
        WHEN OTHERS.
      ENDCASE.
*      wa_f_nucleo-ind_impedi_fi = <fs_nucleo>-ind_impe_fis.
      CLEAR wa_log.
      IF <fs_nucleo>-ind_impe_fis IS INITIAL.
        CLEAR wa_log.
        wa_log-archi = 'Nucleos'.
*      wa_log-descrip = text-026.
        CONCATENATE text-026
                    <fs_nucleo>-partner
               INTO wa_log-descrip
               SEPARATED BY space.
        wa_log-bukrs = <fs_nucleo>-bukrs.
        wa_log-ranl = <fs_nucleo>-ranl.
        APPEND wa_log TO ts_log.
      ENDIF.
**   MTO_INGRESOS
      wa_f_nucleo-mto_ingresos = <fs_nucleo>-mto_ingresos.
      CLEAR wa_log.
      IF <fs_nucleo>-mto_ingresos IS INITIAL.
        CLEAR wa_log.
        wa_log-archi = 'Nucleos'.
        CONCATENATE text-027
                    <fs_nucleo>-partner
               INTO wa_log-descrip
               SEPARATED BY space.
        wa_log-bukrs = <fs_nucleo>-bukrs.
        wa_log-ranl = <fs_nucleo>-ranl.
        APPEND wa_log TO ts_log.
      ENDIF.
**   MTO_DEUDAS_COMPROB
      wa_f_nucleo-mto_deu_compr = <fs_nucleo>-mto_deu_compro.
      CLEAR wa_log.
      IF <fs_nucleo>-mto_deu_compro IS INITIAL.
        CLEAR wa_log.
        wa_log-archi = 'Nucleos'.
        CONCATENATE text-028
                    <fs_nucleo>-partner
               INTO wa_log-descrip
               SEPARATED BY space.
        wa_log-bukrs = <fs_nucleo>-bukrs.
        wa_log-ranl = <fs_nucleo>-ranl.
        APPEND wa_log TO ts_log.
      ENDIF.
**   ID_POSEE_INGRESOS
      IF <fs_nucleo>-mto_ingresos GT 0.
        wa_f_nucleo-id_posee_ingr = 'S'.
      ELSE.
        wa_f_nucleo-id_posee_ingr = 'N'.
      ENDIF.


*      wa_f_nucleo-te_categoria = <fs_nucleo>-natio.
      wa_f_nucleo-te_categoria = 'CR'.
*      WRITE li_intcn3 TO wa_f_nucleo-te_pais.
      wa_f_nucleo-te_pais = '188'.


      DATA: li_intcn3 TYPE t005-intcn3.
      SELECT intcn3
        INTO li_intcn3
        FROM t005
        WHERE land1 = <fs_nucleo>-natio.
      ENDSELECT.

      PERFORM sb_obtener_etnia
                  USING
                     <fs_nucleo>-partner
                  CHANGING
                     wa_f_nucleo-etnia.

      CLEAR wa_string.
      CONCATENATE wa_f_nucleo-num_caso
                   wa_f_nucleo-id_persona
                   wa_f_nucleo-tg_parentesco
                   wa_f_nucleo-te_parentesco
                   wa_f_nucleo-tg_est_person
                   wa_f_nucleo-te_est_person
                   wa_f_nucleo-id_tipo_deu
                   wa_f_nucleo-ind_impedi_fi
                   wa_f_nucleo-mto_ingresos
                   wa_f_nucleo-mto_deu_compr
                   wa_f_nucleo-id_posee_ingr
                   wa_f_nucleo-terminacion_cedula
                   wa_f_nucleo-mto_ingresos_netos
                   wa_f_nucleo-fecha_vencimiento_id
                   wa_f_nucleo-tg_categoria
                   wa_f_nucleo-te_categoria
                   wa_f_nucleo-te_pais
                   '4073'
                   wa_f_nucleo-etnia
             INTO wa_string
             SEPARATED BY '|'.

      CONCATENATE wa_string
                  '|'
          INTO  wa_string .

      APPEND wa_string TO ts_f_nucleos .

    ENDLOOP.


    PERFORM f_exportar_datos TABLES ts_f_nucleos USING 'Nucleos'.



  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'Nucleos'.
    wa_log-descrip = text-020.
    APPEND wa_log TO ts_log.
  ENDIF.



ENDFORM.                    " F_CREAR_NUCLEOS


*&---------------------------------------------------------------------*
*&      Form  f_crear_doc_contacto
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*

FORM f_crear_doc_contacto .


  DATA: wa_caso TYPE string,
       wa_f001 TYPE i,
        lv_mto_deu_compr TYPE bp3100-amnt.



*      seleccionar los parametros de operacio
  REFRESH ts_parambanhvi.

  SELECT *
    INTO TABLE ts_parambanhvi
    FROM zparambanhvi
    WHERE tipo IN  ('TODOS' , 'DOCU'  ) .

*      VALORES FIJOS DE ZPARAMBANHVI
  CLEAR: wa_f_nucleo, wa_caso.

* NUMERO DE ENTIDAD
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'DOCU' campo_fcc = 'TG_CONTACTO'.
  IF sy-subrc EQ 0.
    wa_f_doc-tg_contacto = <fs_parambanhvi>-valor .
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'DOCU'.
    wa_log-descrip =  text-097.
    APPEND wa_log TO ts_log.
  ENDIF.

* NUMERO DE ENTIDAD
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'TODOS' campo_fcc = 'NUM_ENTIDAD'.
  IF sy-subrc EQ 0.
    wa_caso = <fs_parambanhvi>-valor .
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'Documentos'.
    wa_log-descrip =  text-002.
    APPEND wa_log TO ts_log.
  ENDIF.

* numero de agencia
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'TODOS' campo_fcc = 'NUM_AGENCIA'.
  IF sy-subrc EQ 0.
    CONCATENATE wa_caso
                <fs_parambanhvi>-valor
           INTO wa_caso .
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'Documentos'.
    wa_log-descrip = text-003.
    APPEND wa_log TO ts_log.
  ENDIF.

  SORT ts_nucleos BY bukrs ranl te_parentesco.

  UNASSIGN <fs_nucleo>.
  REFRESH ts_f_nucleos .

  LOOP AT ts_nucleos ASSIGNING <fs_nucleo>.

*     NUM CASO, wa_caso se concateno con num_entidad y num_agencia
*    grabar con valor convertible numero de prestamo
    CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
      EXPORTING
        input  = <fs_nucleo>-ranl
      IMPORTING
        output = wa_f_nucleo-num_caso.
    PERFORM f_elimina_pos_2_3 CHANGING wa_f_nucleo-num_caso.

    CONCATENATE  wa_f_nucleo-num_caso
                 wa_caso
            INTO wa_f_doc-num_caso.


    REFRESH: ta_bapiadtel, ta_bapiadfax, ta_bapiadsmtp.
    CLEAR: wa_bapiadtel, wa_bapiadsmtp, wa_f_doc-nombre_contacto.

    CALL FUNCTION 'BAPI_BUPA_ADDRESS_GETDETAIL'
      EXPORTING
        businesspartner = <fs_nucleo>-partner
      TABLES
        bapiadtel       = ta_bapiadtel
        bapiadfax       = ta_bapiadfax
        bapiadsmtp      = ta_bapiadsmtp.

    CONCATENATE       <fs_nucleo>-name_last
                      <fs_nucleo>-name_lst2
                      <fs_nucleo>-name_first
               INTO wa_f_doc-nombre_contacto
               SEPARATED BY space.

    SORT ta_bapiadtel.
    DELETE ADJACENT DUPLICATES FROM ta_bapiadtel COMPARING telephone.
    READ TABLE ta_bapiadtel INTO wa_bapiadtel WITH KEY std_no = 'X'.




    IF wa_bapiadtel-telephone IS NOT INITIAL.
      wa_f_doc-tipo_contacto = 'TF'.
      wa_f_doc-contacto_tel = wa_bapiadtel-telephone.
      wa_f_doc-contacto_email = ' '.
      wa_f_doc-nombre_contacto = wa_f_doc-nombre_contacto.
      READ TABLE ti_telefono WITH  KEY contacto_tel = wa_bapiadtel-telephone.

      IF sy-subrc EQ 4.
        PERFORM crea_file_doc.
      ENDIF.
      ti_telefono-contacto_tel  = wa_bapiadtel-telephone.
      APPEND ti_telefono.
    ENDIF.

    SORT ta_bapiadsmtp.
    DELETE ADJACENT DUPLICATES FROM ta_bapiadsmtp COMPARING e_mail.
    READ TABLE ta_bapiadsmtp INTO wa_bapiadsmtp WITH KEY std_no = 'X'.

    IF wa_bapiadsmtp-e_mail IS NOT INITIAL.
      wa_f_doc-tipo_contacto = 'CE'.
      wa_f_doc-contacto_tel = ' '.
      wa_f_doc-contacto_email = wa_bapiadsmtp-e_mail.
      wa_f_doc-nombre_contacto = wa_f_doc-nombre_contacto.
      PERFORM crea_file_doc.
    ENDIF.

*    READ TABLE ta_bapiadfax INTO wa_bapiadfax WITH KEY std_no = 'X'.
**    IF wa_bapiadfax-fax IS NOT INITIAL.
*      p_fax = wa_bapiadfax-fax.
*    ENDIF.

  ENDLOOP.
  PERFORM f_exportar_datos TABLES ts_f_documentos USING 'Contactos'.
ENDFORM.                    " F_CREAR_documentos





*&---------------------------------------------------------------------*
*&      Form  crea_file_doc
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
FORM crea_file_doc.

  CLEAR wa_string.
  CONCATENATE  wa_f_doc-num_caso
               wa_f_doc-tg_contacto
               wa_f_doc-tipo_contacto
               wa_f_doc-contacto_tel
               wa_f_doc-contacto_email
               wa_f_doc-nombre_contacto
         INTO wa_string
         SEPARATED BY '|'.
  CONCATENATE wa_string
              '|'
      INTO  wa_string .
  APPEND wa_string TO ts_f_documentos .


ENDFORM.                    "crea_file_doc



*&---------------------------------------------------------------------*
*&      Form  F_CREAR_LOTES
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f_crear_lotes .

  DATA: wa_caso TYPE string.
  REFRESH ts_lotes.



  SELECT t1~bukrs
         t1~ranl
         t3~numerofinca
         t3~tomo
         t3~folio
         t3~asiento
         t3~ubicacion
         t3~direcexacta
         t4~numlote
         t4~arealote
         t4~costlotmtr2
         t4~mtotasterreno "mtotasnoterreno
         t1~zzmcompvent
         t3~planocatastro
         t3~zubicacionp
         t3~zpoblado
         t3~id_art_10
    FROM vdarl AS t1
     LEFT OUTER JOIN zcmfinangarant AS t2
    ON t1~ranl EQ t2~idvaloper
    INNER JOIN zcmgarantia AS t3
     ON t2~consecutivo EQ t3~consecutivo
    INNER JOIN  zcmgarantreal AS t4
    ON t2~consecutivo EQ t4~consecutivo
    INTO TABLE ts_lotes
    FOR ALL ENTRIES IN ts_ranl
    WHERE t1~bukrs EQ ts_ranl-bukrs
      AND t1~ranl  EQ ts_ranl-ranl.


  IF sy-subrc NE 0.

    CLEAR wa_log.
    wa_log-archi = 'LOTES'.
    wa_log-descrip = text-029.
    APPEND wa_log TO ts_log.

  ENDIF.

  UNASSIGN <fs_lote>.
  CLEAR: wa_caso, wa_f_lote.

*      seleccionar los parametros de operacio
  REFRESH ts_parambanhvi.

  SELECT *
    INTO TABLE ts_parambanhvi
    FROM zparambanhvi
    WHERE tipo IN  ('TODOS' , 'LOTES' ) .

*      VALORES FIJOS DE ZPARAMBANHVI
  CLEAR: wa_f_lote, wa_caso.

* NUMERO DE ENTIDAD
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'TODOS' campo_fcc = 'NUM_ENTIDAD'.
  IF sy-subrc EQ 0.
    wa_caso = <fs_parambanhvi>-valor .
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'Nucleos'.
    wa_log-descrip =  text-002.
    APPEND wa_log TO ts_log.
  ENDIF.

* numero de agencia
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'TODOS' campo_fcc = 'NUM_AGENCIA'.
  IF sy-subrc EQ 0.
    CONCATENATE wa_caso
                <fs_parambanhvi>-valor
           INTO wa_caso .
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'Lotes'.
    wa_log-descrip = text-003.
    APPEND wa_log TO ts_log.
  ENDIF.
**  ID_LOTE_CASO
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'LOTES' campo_fcc = 'ID_LOTE_CASO'.
  IF sy-subrc EQ 0.
    wa_f_lote-id_lote_caso = <fs_parambanhvi>-valor.
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'LOTES'.
    wa_log-descrip = text-030.
    APPEND wa_log TO ts_log.
  ENDIF.

** TG_ESTADO_LOTE
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'LOTES' campo_fcc = 'TG_ESTADO_LOTE'.
  IF sy-subrc EQ 0.
    wa_f_lote-tg_estado_lote = <fs_parambanhvi>-valor.
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'LOTES'.
    wa_log-descrip = text-031.
    APPEND wa_log TO ts_log.
  ENDIF.
**    TE_ESTADO_LOTE
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'LOTES' campo_fcc = 'TE_ESTADO_LOTE'.
  IF sy-subrc EQ 0.
    wa_f_lote-te_estado_lote = <fs_parambanhvi>-valor.
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'LOTES'.
    wa_log-descrip = text-032.
    APPEND wa_log TO ts_log.
  ENDIF.
**  IND_CONSOLIDADO
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'LOTES' campo_fcc = 'IND_CONSOLIDADO'.
  IF sy-subrc EQ 0.
    wa_f_lote-ind_consolidado = <fs_parambanhvi>-valor.
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'LOTES'.
    wa_log-descrip = text-033.
    APPEND wa_log TO ts_log.
  ENDIF.
**  ID_ART_10
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'LOTES' campo_fcc = 'ID_ART_10'.
  IF sy-subrc EQ 0.
    wa_f_lote-id_art_10 = <fs_parambanhvi>-valor.
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'LOTES'.
    wa_log-descrip = text-034.
    APPEND wa_log TO ts_log.
  ENDIF.

**  NUM_FINCA
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'LOTES' campo_fcc = 'NUM_FINCA'.
  IF sy-subrc EQ 0.
    wa_f_lote-num_finca = <fs_parambanhvi>-valor.
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'LOTES'.
    wa_log-descrip = text-087.
    APPEND wa_log TO ts_log.
  ENDIF.

  REFRESH ts_f_lotes.

  UNASSIGN <fs_ranl>.

  LOOP AT ts_ranl ASSIGNING <fs_ranl>.
    UNASSIGN <fs_lote>.

    READ TABLE ts_lotes
     ASSIGNING <fs_lote>
     WITH KEY bukrs = <fs_ranl>-bukrs
              ranl =  <fs_ranl>-ranl.
    IF sy-subrc EQ 0 AND <fs_lote> IS ASSIGNED.

*     NUM CASO, wa_caso se concateno con num_entidad y num_agencia

*    grabar con valor convertible numero de prestamo
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
        EXPORTING
          input  = <fs_lote>-ranl
        IMPORTING
          output = wa_f_lote-num_caso.
      PERFORM f_elimina_pos_2_3 CHANGING wa_f_lote-num_caso.

      CONCATENATE  wa_f_lote-num_caso
                   wa_caso
              INTO wa_f_lote-num_caso.

**    NUM_FINCA
**      wa_f_lote-num_finca = <fs_lote>-num_finca.
**      IF <fs_lote>-num_finca is initial.
**        clear wa_log.
**        wa_log-archi = 'LOTES'.
**        wa_log-descrip = text-035.
**        wa_log-bukrs = <fs_lote>-bukrs.
**        wa_log-ranl = <fs_lote>-ranl.
**        APPEND wa_log to ts_log.
**      ENDIF.

**    NUM_TOMO
      IF <fs_lote>-num_tomo IS INITIAL.
        wa_f_lote-num_tomo = '0'.
        CLEAR wa_log.
        wa_log-archi = 'LOTES'.
        wa_log-descrip = text-036 .
        wa_log-bukrs = <fs_lote>-bukrs.
        wa_log-ranl = <fs_lote>-ranl.
        APPEND wa_log TO ts_log.
      ELSE.
        wa_f_lote-num_tomo = <fs_lote>-num_tomo.
      ENDIF.
**    NUM_FOLIO
      wa_f_lote-num_folio = <fs_lote>-num_folio.
      wa_f_lote-id_art_10 = 'N'.
      IF <fs_lote>-num_folio IS INITIAL.
        wa_f_lote-id_art_10 = 'S'.
        CLEAR wa_log.
        wa_log-archi = 'LOTES'.
        wa_log-descrip = text-037.
        wa_log-bukrs = <fs_lote>-bukrs.
        wa_log-ranl = <fs_lote>-ranl.
        APPEND wa_log TO ts_log.
      ENDIF.
**    NUM_ASIENTO

      IF <fs_lote>-num_asiento IS INITIAL.
        wa_f_lote-num_asiento = '0'.
        CLEAR wa_log.
        wa_log-archi = 'LOTES'.
        wa_log-descrip = text-038.
        wa_log-bukrs = <fs_lote>-bukrs.
        wa_log-ranl = <fs_lote>-ranl.
        APPEND wa_log TO ts_log.
      ELSE.
        wa_f_lote-num_asiento = <fs_lote>-num_asiento.
      ENDIF.
**    NUM_PROVINCIA
      wa_f_lote-num_provincia = <fs_lote>-ubicacion+0(1).
      IF <fs_lote>-ubicacion IS INITIAL.
        CLEAR wa_log.
        wa_log-archi = 'LOTES'.
        wa_log-descrip = text-039.
        wa_log-bukrs = <fs_lote>-bukrs.
        wa_log-ranl = <fs_lote>-ranl.
        APPEND wa_log TO ts_log.
      ENDIF.
**   NUM_CANTON
      wa_f_lote-num_canton = <fs_lote>-ubicacion+1(2).
**   NUM_DISTRITO
      wa_f_lote-num_distrito = <fs_lote>-ubicacion+3(2).
**      DES_DIRECCION_EXACTA
      wa_f_lote-des_dir_exacta = <fs_lote>-direccion.
      IF <fs_lote>-direccion IS INITIAL.
        CLEAR wa_log.
        wa_log-archi = 'LOTES'.
        wa_log-descrip = text-040.
        wa_log-bukrs = <fs_lote>-bukrs.
        wa_log-ranl = <fs_lote>-ranl.
        APPEND wa_log TO ts_log.
      ENDIF.
**      NUM_LOTE
      wa_f_lote-num_lote = <fs_lote>-num_lote.
      IF <fs_lote>-num_lote IS INITIAL.
        CLEAR wa_log.
        wa_log-archi = 'LOTES'.
        wa_log-descrip = text-041.
        wa_log-bukrs = <fs_lote>-bukrs.
        wa_log-ranl = <fs_lote>-ranl.
        APPEND wa_log TO ts_log.
      ENDIF.
**      AREA_LOTE
      wa_f_lote-area_lote = <fs_lote>-area_lote.
      IF <fs_lote>-area_lote IS INITIAL.
        CLEAR wa_log.
        wa_log-archi = 'LOTES'.
        wa_log-descrip = text-042.
        wa_log-bukrs = <fs_lote>-bukrs.
        wa_log-ranl = <fs_lote>-ranl.
        APPEND wa_log TO ts_log.
      ENDIF.
**    MTO_COSTO_METRO
      wa_f_lote-mto_costo_metro = <fs_lote>-mto_cost_mt.
      IF <fs_lote>-mto_cost_mt IS INITIAL.
        CLEAR wa_log.
        wa_log-archi = 'LOTES'.
        wa_log-descrip = text-043.
        wa_log-bukrs = <fs_lote>-bukrs.
        wa_log-ranl = <fs_lote>-ranl.
        APPEND wa_log TO ts_log.
      ENDIF.
**    MTO_VALOR_TASADO
      wa_f_lote-mto_valor_tasado = <fs_lote>-mto_val_tas.
      IF <fs_lote>-mto_val_tas IS INITIAL.
        CLEAR wa_log.
        wa_log-archi = 'LOTES'.
        wa_log-descrip = text-044.
        wa_log-bukrs = <fs_lote>-bukrs.
        wa_log-ranl = <fs_lote>-ranl.
        APPEND wa_log TO ts_log.
      ENDIF.
**    MTO_VALOR_VENTA
      wa_f_lote-mto_valor_venta = <fs_lote>-mto_val_vent.
      IF <fs_lote>-mto_val_vent IS INITIAL.
        CLEAR wa_log.
        wa_log-archi = 'LOTES'.
        wa_log-descrip = text-045.
        wa_log-bukrs = <fs_lote>-bukrs.
        wa_log-ranl = <fs_lote>-ranl.
        APPEND wa_log TO ts_log.
      ENDIF.
**    NUM_PLANO_CATASTRO
      wa_f_lote-num_plano_catas = <fs_lote>-num_plano.
      IF <fs_lote>-num_plano IS INITIAL.
        CLEAR wa_log.
        wa_log-archi = 'LOTES'.
        wa_log-descrip = text-047.
        wa_log-bukrs = <fs_lote>-bukrs.
        wa_log-ranl = <fs_lote>-ranl.
        APPEND wa_log TO ts_log.
      ENDIF.

* Poblado

      CLEAR wa_zpoblado.
      IF   <fs_lote>-zubicacionp IS ASSIGNED.
        IF   <fs_lote>-zubicacionp IS NOT INITIAL.
          CONDENSE <fs_lote>-zubicacionp.
          SELECT *
            FROM zpoblados
            INTO TABLE wa_zpoblado
            WHERE zubicacionp = <fs_lote>-zubicacionp.
          READ TABLE wa_zpoblado INDEX 1.
          MOVE  wa_zpoblado-zcodpobl TO  wa_f_lote-poblado.
        ENDIF.
      ENDIF.

      break jvargas.
      CLEAR wa_string.

*articuo 10
      MOVE <fs_lote>-id_art_10  TO wa_f_lote-id_art_10.



      CONCATENATE wa_f_lote-num_caso
                  wa_f_lote-id_lote_caso
                  wa_f_lote-tg_estado_lote
                  wa_f_lote-te_estado_lote
                  wa_f_lote-num_finca
                  wa_f_lote-num_tomo
                  wa_f_lote-num_folio
                  wa_f_lote-num_asiento
                  wa_f_lote-num_provincia
                  wa_f_lote-num_canton
                  wa_f_lote-num_distrito
                  wa_f_lote-des_dir_exacta
                  wa_f_lote-num_lote
                  wa_f_lote-area_lote
                  wa_f_lote-mto_costo_metro
                  wa_f_lote-mto_valor_tasado
                  wa_f_lote-mto_valor_venta
                  wa_f_lote-num_plano_catas
                  wa_f_lote-ind_consolidado
                  wa_f_lote-id_art_10
                  '0'
                  wa_f_lote-poblado
            INTO  wa_string
            SEPARATED BY '|'.

      CONCATENATE wa_string
                  '|'
                INTO wa_string.
      APPEND wa_string TO ts_f_lotes.

    ELSE.
      CLEAR wa_log.
      wa_log-archi = 'LOTES'.
      wa_log-descrip = text-048.
      wa_log-bukrs = <fs_ranl>-bukrs.
      wa_log-ranl = <fs_ranl>-ranl.
      APPEND wa_log TO ts_log.
    ENDIF.

  ENDLOOP.

  PERFORM f_exportar_datos TABLES ts_f_lotes USING 'Lotes'.



ENDFORM.                    " F_CREAR_LOTES
*&---------------------------------------------------------------------*
*&      Form  F_CREAR_CONSTRUC
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f_crear_construc .

  REFRESH ts_construc.

  DATA: wa_caso TYPE string.
  REFRESH ts_lotes.

  SELECT t1~bukrs
         t1~ranl
         t1~zzprograma
         t3~areaconst
         t3~costconstmtr2
         t3~mtotasnoterreno
         t1~zzmcompvent
         t1~zzproposito
         t1~zzpresingastos
         t1~tg_constructora
         t1~te_constructora
         t1~jefe_familia
         t1~id_constructora
         t14~partner  " responsable civil
         t15~grp       " Tipo profesion
        FROM vdarl AS t1
    LEFT JOIN zcmfinangarant AS t2
    ON t1~ranl EQ t2~idvaloper
    INNER JOIN zcmgarantreal AS t3
    ON t2~consecutivo EQ t3~consecutivo
    LEFT JOIN bp3010 AS t14      "ID INGENIERO responsable
    ON t1~zzprorespon EQ t14~partner
       AND t14~grp_typ EQ '906'
        LEFT JOIN bp3010 AS t15
      ON  t1~zzprorespon EQ t15~partner AND t15~grp_typ EQ '905' "Profesional
    INTO TABLE ts_construc
    FOR ALL ENTRIES IN ts_ranl
    WHERE t1~bukrs EQ ts_ranl-bukrs
      AND t1~ranl  EQ ts_ranl-ranl.


  IF sy-subrc NE 0.

    CLEAR wa_log.
    wa_log-archi = 'CONSTRUC'.
    wa_log-descrip = text-049.
    APPEND wa_log TO ts_log.

  ENDIF.

  UNASSIGN <fs_construc>.
  CLEAR: wa_caso, wa_f_construc.

*      seleccionar los parametros de operacio
  REFRESH ts_parambanhvi.

  SELECT *
    INTO TABLE ts_parambanhvi
    FROM zparambanhvi
    WHERE tipo IN  ('TODOS' , 'CONSTRUC' ) .

*      VALORES FIJOS DE ZPARAMBANHVI
  CLEAR: wa_f_lote, wa_caso.

* NUMERO DE ENTIDAD
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'TODOS' campo_fcc = 'NUM_ENTIDAD'.
  IF sy-subrc EQ 0.
    wa_caso = <fs_parambanhvi>-valor .
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'CONSTRUC'.
    wa_log-descrip =  text-002.
    APPEND wa_log TO ts_log.
  ENDIF.

* numero de agencia
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'TODOS' campo_fcc = 'NUM_AGENCIA'.
  IF sy-subrc EQ 0.
    CONCATENATE wa_caso
                <fs_parambanhvi>-valor
           INTO wa_caso .
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'CONSTRUC'.
    wa_log-descrip = text-003.
    APPEND wa_log TO ts_log.
  ENDIF.
**  ID_CONSTRUCCION
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'CONSTRUC' campo_fcc = 'ID_CONSTRUCCION'.
  IF sy-subrc EQ 0.
    wa_f_construc-id_construccion = <fs_parambanhvi>-valor.
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'CONSTRUC'.
    wa_log-descrip = text-050.
    APPEND wa_log TO ts_log.
  ENDIF.
** TG_ESTADO_CONSTRUCCION
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'CONSTRUC' campo_fcc = 'TG_ESTADO_CONSTRUCCION'.
  IF sy-subrc EQ 0.
    wa_f_construc-tg_estado_constr = <fs_parambanhvi>-valor.
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'CONSTRUC'.
    wa_log-descrip = text-051.
    APPEND wa_log TO ts_log.
  ENDIF.
**    TE_ESTADO_CONSTRUCCION
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'CONSTRUC' campo_fcc = 'TE_ESTADO_CONSTRUCCION'.
  IF sy-subrc EQ 0.
    wa_f_construc-te_estado_constr = <fs_parambanhvi>-valor.
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'CONSTRUC'.
    wa_log-descrip = text-052.
    APPEND wa_log TO ts_log.
  ENDIF.
**  PLANO_PROTOTIPO
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'CONSTRUC' campo_fcc = 'PLANO_PROTOTIPO'.
  IF sy-subrc EQ 0.
    wa_f_construc-plano_prototipo = <fs_parambanhvi>-valor.
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'CONSTRUC'.
    wa_log-descrip = text-053.
    APPEND wa_log TO ts_log.
  ENDIF.
**  TG_RESPONSABLE_CIVIL
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'CONSTRUC' campo_fcc = 'TG_RESPONSABLE_CIVIL'.
  IF sy-subrc EQ 0.
    wa_f_construc-tg_resp_civil = <fs_parambanhvi>-valor.
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'CONSTRUC'.
    wa_log-descrip = text-054.
    APPEND wa_log TO ts_log.
  ENDIF.

**  ID_RESPONSABLE_CIVIL ID_RESPONSABLE_CIVIL

*

  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'CONSTRUC' campo_fcc = 'ID_RESPONSABLE_CIVIL'.
  IF sy-subrc EQ 0.
    wa_f_construc-id_resp_civil = <fs_parambanhvi>-valor.
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'CONSTRUC'.
    wa_log-descrip = text-088.
    APPEND wa_log TO ts_log.
  ENDIF.




**   TE_RESPONSABLE_CIVIL
  "  UNASSIGN <fs_parambanhvi>.
  "  READ TABLE ts_parambanhvi
  "   ASSIGNING <fs_parambanhvi>
  "    WITH KEY tipo = 'CONSTRUC' campo_fcc = 'TE_RESPONSABLE_CIVIL'.
  "  IF sy-subrc EQ 0.
  "    wa_f_construc-te_resp_civil = <fs_parambanhvi>-valor.
  "  ELSE.
  "    CLEAR wa_log.
  "    wa_log-archi = 'CONSTRUC'.
  "    wa_log-descrip = text-089.
  "    APPEND wa_log TO ts_log.
  "  ENDIF.



  REFRESH ts_f_construc.

  UNASSIGN <fs_ranl>.
  LOOP AT ts_ranl ASSIGNING <fs_ranl>.

    UNASSIGN <fs_construc>.

    READ TABLE ts_construc
     ASSIGNING <fs_construc>
     WITH KEY bukrs = <fs_ranl>-bukrs
              ranl =  <fs_ranl>-ranl.
    IF sy-subrc EQ 0 AND <fs_construc> IS ASSIGNED.

* Tipo Profesional

      SELECT cod_sap
             cod_banhvi
        FROM zbp001eqtipoprof
        INTO TABLE ts_tipoprofes.

      UNASSIGN <fs_profesio>.
      REFRESH ts_f_profesios.
      SORT: ts_profesios BY partner,
            ts_profe_bps BY partner.
* codigo de profesion
      CLEAR wa_tipprofesio.
      READ TABLE ts_tipoprofes
       INTO  wa_tipprofesio
       WITH KEY cod_sap  = <fs_construc>-te_profe.

      MOVE wa_tipprofesio-cod_banhvi TO  wa_f_construc-te_resp_civil  .
* Fin tipo profesional


*     NUM CASO, wa_caso se concateno con num_entidad y num_agencia
*    grabar con valor convertible numero de prestamo
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
        EXPORTING
          input  = <fs_construc>-ranl
        IMPORTING
          output = wa_f_construc-num_caso.
      PERFORM f_elimina_pos_2_3 CHANGING wa_f_construc-num_caso.

      CONCATENATE  wa_f_construc-num_caso
                   wa_caso
              INTO wa_f_construc-num_caso.

**    AREA_CONSTRUCCION
      wa_f_construc-area_constr = <fs_construc>-area_constr.
      IF <fs_construc>-area_constr IS INITIAL.
        CLEAR wa_log.
        wa_log-archi = 'CONSTRUC'.
        wa_log-descrip = text-055.
        wa_log-bukrs = <fs_construc>-bukrs.
        wa_log-ranl = <fs_construc>-ranl.
        APPEND wa_log TO ts_log.
      ENDIF.

**   MTO_COSTO_METRO
      wa_f_construc-mto_costo_metro = <fs_construc>-mto_costo_metro.
      IF <fs_construc>-mto_costo_metro IS INITIAL.
        CLEAR wa_log.
        wa_log-archi = 'CONSTRUC'.
        wa_log-descrip = text-056.
        wa_log-bukrs = <fs_construc>-bukrs.
        wa_log-ranl = <fs_construc>-ranl.
        APPEND wa_log TO ts_log.
      ENDIF.
**   MTO_TASADO_CONSTRUCCION
      wa_f_construc-mto_tas_constr = <fs_construc>-mto_tas_constr.
      IF <fs_construc>-mto_tas_constr IS INITIAL.
        CLEAR wa_log.
        wa_log-archi = 'CONSTRUC'.
        wa_log-descrip = text-057.
        wa_log-bukrs = <fs_construc>-bukrs.
        wa_log-ranl = <fs_construc>-ranl.
        APPEND wa_log TO ts_log.
      ENDIF.
**   MTO_VENTA_CONSTRUCCION
      IF <fs_construc>-proposito EQ '0002'.
        wa_f_construc-mto_vent_constr = <fs_construc>-mto_tas_constr.
      ELSE.
        wa_f_construc-mto_vent_constr = <fs_construc>-presingastos .
      ENDIF.

      IF <fs_construc>-mto_vent_constr IS INITIAL.
        CLEAR wa_log.
        wa_log-archi = 'CONSTRUC'.
        wa_log-descrip = text-058.
        wa_log-bukrs = <fs_construc>-bukrs.
        wa_log-ranl = <fs_construc>-ranl.
        APPEND wa_log TO ts_log.
      ENDIF.


      DATA: li_number LIKE but0id-idnumber.
      CLEAR li_number.
      IF <fs_construc>-te_resp_civil IS NOT INITIAL.
        SELECT idnumber
          INTO li_number
           FROM but0id
           WHERE partner = <fs_construc>-te_resp_civil.
          MOVE li_number TO  wa_f_construc-id_resp_civil.
        ENDSELECT.
      ENDIF.
      break jvargas.

      CLEAR wa_zvdarl.
      SELECT SINGLE *
    FROM zvdarl
    INTO wa_zvdarl
    WHERE bukrs EQ <fs_construc>-bukrs
      AND ranl  EQ <fs_construc>-ranl.


      IF sy-subrc EQ 0.

        MOVE: wa_zvdarl-jefe_familia TO wa_f_construc-jefe_familia.


        IF wa_f_construc-jefe_familia EQ  'N'.
          MOVE  wa_zvdarl-tg_constructora TO wa_f_construc-tg_constructora.
          MOVE:  wa_zvdarl-te_constructora TO wa_f_construc-te_constructora,
            wa_zvdarl-id_constructora TO wa_f_construc-id_constructora.
        ENDIF.

      ENDIF.

      wa_f_construc-bonopatio = 'P'.
      IF  <fs_construc>-zzprograma EQ '0011'.
        wa_f_construc-bonopatio = 'S'.
      ENDIF.


      CLEAR wa_string.


      CONCATENATE wa_f_construc-num_caso
                  wa_f_construc-id_construccion
                  wa_f_construc-tg_estado_constr
                  wa_f_construc-te_estado_constr
                  wa_f_construc-area_constr
                  wa_f_construc-mto_costo_metro
                  wa_f_construc-mto_tas_constr
                  wa_f_construc-mto_vent_constr
                  wa_f_construc-plano_prototipo
                  wa_f_construc-tg_resp_civil
                  wa_f_construc-te_resp_civil
                  wa_f_construc-id_resp_civil
                  wa_f_construc-bonopatio
                  wa_f_construc-jefe_familia
                  wa_f_construc-tg_constructora
                  wa_f_construc-te_constructora
                  wa_f_construc-id_constructora
            INTO  wa_string
            SEPARATED BY '|'.

      CONCATENATE wa_string
                  '|'
                INTO wa_string.
      APPEND wa_string TO ts_f_construc.


*      CONCATENATE wa_f_construc-num_caso
*                  wa_f_construc-id_construccion
*                  wa_f_construc-tg_estado_constr
*                  wa_f_construc-te_estado_constr
*                  wa_f_construc-area_constr
*                  wa_f_construc-mto_costo_metro
*                  wa_f_construc-mto_tas_constr
*                  wa_f_construc-mto_vent_constr
*                  wa_f_construc-plano_prototipo
*                  wa_f_construc-tg_resp_civil
*                  wa_f_construc-te_resp_civil
*                  wa_f_construc-id_resp_civil
*                  wa_f_construc-bonopatio
*            INTO  wa_string
*            SEPARATED BY '|'.


    ELSE.

      CLEAR wa_log.
      wa_log-archi = 'Construc'.
      wa_log-descrip = text-061.
      wa_log-bukrs = <fs_ranl>-bukrs.
      wa_log-ranl = <fs_ranl>-ranl.
      APPEND wa_log TO ts_log.
    ENDIF.

  ENDLOOP.



  PERFORM f_exportar_datos TABLES ts_f_construc USING 'Construc'.


ENDFORM.                    " F_CREAR_CONSTRUC
*&---------------------------------------------------------------------*
*&      Form  F_CREAR_PIEZAS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f_crear_piezas .

  DATA: wa_caso TYPE string.
  REFRESH: ts_f_piezas,
           ts_eqpiezas.

*      seleccionar los parametros de operacio
  REFRESH ts_parambanhvi.

  SELECT *
    INTO TABLE ts_parambanhvi
    FROM zparambanhvi
    WHERE tipo IN  ('TODOS' , 'PIEZAS' ) .

*      VALORES FIJOS DE ZPARAMBANHVI
  CLEAR: wa_f_pieza, wa_caso.

* NUMERO DE ENTIDAD
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'TODOS' campo_fcc = 'NUM_ENTIDAD'.
  IF sy-subrc EQ 0.
    wa_caso = <fs_parambanhvi>-valor .
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'PIEZAS'.
    wa_log-descrip =  text-002.
    APPEND wa_log TO ts_log.
  ENDIF.

* numero de agencia
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'TODOS' campo_fcc = 'NUM_AGENCIA'.
  IF sy-subrc EQ 0.
    CONCATENATE wa_caso
                <fs_parambanhvi>-valor
           INTO wa_caso .
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'PIEZAS'.
    wa_log-descrip = text-003.
    APPEND wa_log TO ts_log.
  ENDIF.
**  ID CONSTRUCCION
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
    ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'PIEZAS' campo_fcc = 'ID_CONSTRUCCION'.
  IF sy-subrc EQ 0.
    wa_f_pieza-id_construc = <fs_parambanhvi>-valor.
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'PIEZAS'.
    wa_log-descrip = text-062.
    APPEND wa_log TO ts_log.
  ENDIF.
**  CG_PIEZA
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
    ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'PIEZAS' campo_fcc = 'CG_PIEZA'.
  IF sy-subrc EQ 0.
    wa_f_pieza-cg_pieza = <fs_parambanhvi>-valor.
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'PIEZAS'.
    wa_log-descrip = text-063.
    APPEND wa_log TO ts_log.
  ENDIF.

  SELECT *
    FROM zbp008eqpiezas
    INTO TABLE ts_eqpiezas.

  IF sy-subrc EQ 0.
    UNASSIGN <fs_ranl>.
    LOOP AT ts_ranl ASSIGNING <fs_ranl>.
      UNASSIGN <fs_construc>.

*     NUM CASO, wa_caso se concateno con num_entidad y num_agencia
*    grabar con valor convertible numero de prestamo
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
        EXPORTING
          input  = <fs_ranl>-ranl
        IMPORTING
          output = wa_f_pieza-num_caso.

      PERFORM f_elimina_pos_2_3 CHANGING  wa_f_pieza-num_caso.

      CONCATENATE  wa_f_pieza-num_caso
                   wa_caso
              INTO wa_f_pieza-num_caso.

      UNASSIGN <fs_eqpieza>.

      LOOP AT  ts_eqpiezas ASSIGNING <fs_eqpieza>.

        wa_f_pieza-ce_pieza = <fs_eqpieza>-cod_banhvi.
        wa_f_pieza-cant_pieza = <fs_eqpieza>-cant_def.

        CLEAR wa_string.
        CONCATENATE wa_f_pieza-num_caso
                    wa_f_pieza-id_construc
                    wa_f_pieza-cg_pieza
                    wa_f_pieza-ce_pieza
                    wa_f_pieza-cant_pieza
                INTO wa_string
              SEPARATED BY '|'.
        CONCATENATE wa_string
                    '|'
                INTO wa_string.

        APPEND wa_string TO ts_f_piezas.

      ENDLOOP.
    ENDLOOP.

    PERFORM f_exportar_datos TABLES ts_f_piezas USING 'Piezas'.
  ELSE.

    CLEAR wa_log.
    wa_log-archi = 'PIEZAS'.
    wa_log-descrip = text-064.
    APPEND wa_log TO ts_log.
  ENDIF.

ENDFORM.                    " F_CREAR_PIEZAS
*&---------------------------------------------------------------------*
*&      Form  F_CREAR_ACABADOS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f_crear_acabados .


  DATA: wa_caso TYPE string.
  REFRESH: ts_f_acabados,
           ts_eqacabados.

*      seleccionar los parametros de operacio
  REFRESH ts_parambanhvi.

  SELECT *
    INTO TABLE ts_parambanhvi
    FROM zparambanhvi
    WHERE tipo IN  ('TODOS' , 'ACABADOS' ) .

*      VALORES FIJOS DE ZPARAMBANHVI
  CLEAR: wa_f_acabado, wa_caso.

* NUMERO DE ENTIDAD
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'TODOS' campo_fcc = 'NUM_ENTIDAD'.
  IF sy-subrc EQ 0.
    wa_caso = <fs_parambanhvi>-valor .
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'ACABADOS'.
    wa_log-descrip =  text-002.
    APPEND wa_log TO ts_log.
  ENDIF.

* numero de agencia
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'TODOS' campo_fcc = 'NUM_AGENCIA'.
  IF sy-subrc EQ 0.
    CONCATENATE wa_caso
                <fs_parambanhvi>-valor
           INTO wa_caso .
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'ACABADOS'.
    wa_log-descrip = text-003.
    APPEND wa_log TO ts_log.
  ENDIF.
**  ID CONSTRUCCION
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
    ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'ACABADOS' campo_fcc = 'ID_CONSTRUCCION'.
  IF sy-subrc EQ 0.
    wa_f_acabado-id_construc = <fs_parambanhvi>-valor.
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'ACABADOS'.
    wa_log-descrip = text-065.
    APPEND wa_log TO ts_log.
  ENDIF.
**  CG_SISTEMA_CONSTRUCTIVO
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
    ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'ACABADOS' campo_fcc = 'CG_SISTEMA_CONSTRUCTIVO'.
  IF sy-subrc EQ 0.
    wa_f_acabado-cg_sist_construc = <fs_parambanhvi>-valor.
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'ACABADOS'.
    wa_log-descrip = text-066.
    APPEND wa_log TO ts_log.
  ENDIF.

***   CG_ACABADO
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
    ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'ACABADOS' campo_fcc = 'CG_ACABADO'.
  IF sy-subrc EQ 0.
    wa_f_acabado-cg_acabado = <fs_parambanhvi>-valor.
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'ACABADOS'.
    wa_log-descrip = text-067.
    APPEND wa_log TO ts_log.
  ENDIF.


  SELECT *
    FROM zbp009eqacabados
    INTO TABLE ts_eqacabados.

  IF sy-subrc EQ 0.
    UNASSIGN <fs_ranl>.
    LOOP AT ts_ranl ASSIGNING <fs_ranl>.
      UNASSIGN <fs_construc>.

*     NUM CASO, wa_caso se concateno con num_entidad y num_agencia
*    grabar con valor convertible numero de prestamo
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
        EXPORTING
          input  = <fs_ranl>-ranl
        IMPORTING
          output = wa_f_acabado-num_caso.
      PERFORM f_elimina_pos_2_3 CHANGING  wa_f_acabado-num_caso.

      CONCATENATE  wa_f_acabado-num_caso
                   wa_caso
              INTO wa_f_acabado-num_caso.

      UNASSIGN <fs_eqacabado>.

      LOOP AT  ts_eqacabados ASSIGNING <fs_eqacabado>.

        wa_f_acabado-ce_sist_construc = <fs_eqacabado>-cod_banhvi.
        wa_f_acabado-ce_acabado = <fs_eqacabado>-subcod_banhvi.

        CLEAR wa_string.
        CONCATENATE wa_f_acabado-num_caso
                    wa_f_acabado-id_construc
                    wa_f_acabado-cg_sist_construc
                    wa_f_acabado-ce_sist_construc
                    wa_f_acabado-cg_acabado
                    wa_f_acabado-ce_acabado
                INTO wa_string
              SEPARATED BY '|'.
        CONCATENATE wa_string
                    '|'
                INTO wa_string.

        APPEND wa_string TO ts_f_acabados.

      ENDLOOP.
    ENDLOOP.

    PERFORM f_exportar_datos TABLES ts_f_acabados USING 'Acabados'.
  ELSE.

    CLEAR wa_log.
    wa_log-archi = 'ACABADOS'.
    wa_log-descrip = text-069.
    APPEND wa_log TO ts_log.
  ENDIF.

ENDFORM.                    " F_CREAR_ACABADOS
*&---------------------------------------------------------------------*
*&      Form  F_CREAR_APORTES
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f_crear_aportes .


  DATA: wa_caso TYPE string.
  REFRESH: ts_f_aportes,
           ts_aportes.

*      seleccionar los parametros de operacio
  REFRESH ts_parambanhvi.

  SELECT *
    INTO TABLE ts_parambanhvi
    FROM zparambanhvi
    WHERE tipo IN  ('TODOS' , 'APORTES' ) .

*      VALORES FIJOS DE ZPARAMBANHVI
  CLEAR: wa_f_aporte, wa_caso.

* NUMERO DE ENTIDAD
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'TODOS' campo_fcc = 'NUM_ENTIDAD'.
  IF sy-subrc EQ 0.
    wa_caso = <fs_parambanhvi>-valor .
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'APORTES'.
    wa_log-descrip =  text-002.
    APPEND wa_log TO ts_log.
  ENDIF.

* numero de agencia
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'TODOS' campo_fcc = 'NUM_AGENCIA'.
  IF sy-subrc EQ 0.
    CONCATENATE wa_caso
                <fs_parambanhvi>-valor
           INTO wa_caso .
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'APORTES'.
    wa_log-descrip = text-003.
    APPEND wa_log TO ts_log.
  ENDIF.
**  TG_TIPO_APORTE
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
    ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'APORTES' campo_fcc = 'TG_TIPO_APORTE'.
  IF sy-subrc EQ 0.
    wa_f_aporte-tg_tipo_aporte = <fs_parambanhvi>-valor.
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'APORTES'.
    wa_log-descrip = text-070.
    APPEND wa_log TO ts_log.
  ENDIF.

  SELECT bukrs
         ranl
         zzmontoaporte
    FROM vdarl
    INTO TABLE ts_aportes
    FOR ALL ENTRIES IN ts_ranl
    WHERE bukrs EQ ts_ranl-bukrs
      AND ranl  EQ ts_ranl-ranl.

  IF sy-subrc EQ 0.
    UNASSIGN <fs_aporte>.
    LOOP AT ts_aportes ASSIGNING <fs_aporte>.

*     NUM CASO, wa_caso se concateno con num_entidad y num_agencia
*    grabar con valor convertible numero de prestamo
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
        EXPORTING
          input  = <fs_aporte>-ranl
        IMPORTING
          output = wa_f_aporte-num_caso.
      PERFORM f_elimina_pos_2_3 CHANGING wa_f_aporte-num_caso.

      CONCATENATE  wa_f_aporte-num_caso
                   wa_caso
              INTO wa_f_aporte-num_caso.


      wa_f_aporte-te_tipo_aporte = 'EF'.
      wa_f_aporte-mto_aporte = <fs_aporte>-mto_aporte.

      CLEAR wa_string.
      CONCATENATE wa_f_aporte-num_caso
                  wa_f_aporte-tg_tipo_aporte
                  wa_f_aporte-te_tipo_aporte
                  wa_f_aporte-mto_aporte
              INTO wa_string
              SEPARATED BY '|'.
      CONCATENATE wa_string
                  '|'
            INTO  wa_string.
      APPEND wa_string TO ts_f_aportes.

    ENDLOOP.

    PERFORM f_exportar_datos TABLES ts_f_aportes USING 'Aportes'.
  ELSE.

    CLEAR wa_log.
    wa_log-archi = 'APARTES'.
    wa_log-descrip = text-071.
    APPEND wa_log TO ts_log.
  ENDIF.

ENDFORM.                    " F_CREAR_APORTES
*&---------------------------------------------------------------------*
*&      Form  F_CREAR_GASTOS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f_crear_gastos .


  DATA: wa_caso TYPE string.
  REFRESH: ts_f_gastos,
           ts_gastos.

*      seleccionar los parametros de operacio
  REFRESH ts_parambanhvi.

  SELECT *
    INTO TABLE ts_parambanhvi
    FROM zparambanhvi
    WHERE tipo IN  ('TODOS' , 'GASTOS' ) .

*      VALORES FIJOS DE ZPARAMBANHVI
  CLEAR: wa_f_gasto, wa_caso.

* NUMERO DE ENTIDAD
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'TODOS' campo_fcc = 'NUM_ENTIDAD'.
  IF sy-subrc EQ 0.
    wa_caso = <fs_parambanhvi>-valor .
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'GASTOS'.
    wa_log-descrip =  text-002.
    APPEND wa_log TO ts_log.
  ENDIF.

* numero de agencia
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
   ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'TODOS' campo_fcc = 'NUM_AGENCIA'.
  IF sy-subrc EQ 0.
    CONCATENATE wa_caso
                <fs_parambanhvi>-valor
           INTO wa_caso .
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'GASTOS'.
    wa_log-descrip = text-003.
    APPEND wa_log TO ts_log.
  ENDIF.
**  TG_TIPO_APORTE
  UNASSIGN <fs_parambanhvi>.
  READ TABLE ts_parambanhvi
    ASSIGNING <fs_parambanhvi>
    WITH KEY tipo = 'GASTOS' campo_fcc = 'TG_GASTO_CIERRE'.
  IF sy-subrc EQ 0.
    wa_f_gasto-tg_gasto_cierre = <fs_parambanhvi>-valor.
  ELSE.
    CLEAR wa_log.
    wa_log-archi = 'GASTO'.
    wa_log-descrip = text-072.
    APPEND wa_log TO ts_log.
  ENDIF.

* selecciono los gastos
  SELECT t1~bukrs
         t1~ranl
         t1~gsart
         t4~cod_banhvi " equivalencia del proposito para ind de costeo
         t3~cod_banhvi
         t2~bkond
    FROM vdarl AS t1
    INNER JOIN vzzkopo AS t2
    ON  t1~bukrs EQ t2~bukrs
     AND t1~ranl EQ t2~rkey1
    INNER JOIN zbp007eqtipgas AS t3
     ON t2~skoart EQ t3~cod_sap
    LEFT JOIN zbp005eqpropos AS t4
     ON t1~zzproposito EQ t4~cod_sap
    INTO TABLE ts_gastos
    FOR ALL ENTRIES IN ts_ranl
    WHERE t1~bukrs EQ ts_ranl-bukrs
      AND t1~ranl  EQ ts_ranl-ranl.

  IF sy-subrc EQ 0.
    UNASSIGN <fs_gasto>.
    LOOP AT ts_gastos ASSIGNING <fs_gasto>.

*     NUM CASO, wa_caso se concateno con num_entidad y num_agencia
*    grabar con valor convertible numero de prestamo
      CALL FUNCTION 'CONVERSION_EXIT_ALPHA_OUTPUT'
        EXPORTING
          input  = <fs_gasto>-ranl
        IMPORTING
          output = wa_f_gasto-num_caso.
      PERFORM f_elimina_pos_2_3 CHANGING  wa_f_gasto-num_caso.

      CONCATENATE  wa_f_gasto-num_caso
                   wa_caso
              INTO wa_f_gasto-num_caso.

      wa_f_gasto-te_gasto_cierre = <fs_gasto>-te_gasto_cierre.
      wa_f_gasto-mto_gasto_cierre = <fs_gasto>-mto_gasto_cierre.

      CASE <fs_gasto>-gsart.
        WHEN 'ZBA' OR 'ZPI'.
          wa_f_gasto-ind_costeo = 'S'.
        WHEN 'ZCB'.
          IF <fs_gasto>-eq_propo EQ 'CL'
            OR <fs_gasto>-eq_propo EQ 'CVE'.
            wa_f_gasto-ind_costeo = 'N'.
          ELSE.
            wa_f_gasto-ind_costeo = 'S'.
          ENDIF.
        WHEN 'ZCP'.
          wa_f_gasto-ind_costeo = 'N'.
        WHEN OTHERS.
      ENDCASE.


      CLEAR wa_string.
      CONCATENATE wa_f_gasto-num_caso
                  wa_f_gasto-tg_gasto_cierre
                  wa_f_gasto-te_gasto_cierre
                  wa_f_gasto-mto_gasto_cierre
                  wa_f_gasto-ind_costeo
              INTO wa_string
              SEPARATED BY '|'.
      CONCATENATE wa_string
                  '|'
            INTO  wa_string.
      APPEND wa_string TO ts_f_gastos.

    ENDLOOP.

    PERFORM f_exportar_datos TABLES ts_f_gastos USING 'Gastos'.
  ELSE.

    CLEAR wa_log.
    wa_log-archi = 'GASTOS'.
    wa_log-descrip = text-071.
    APPEND wa_log TO ts_log.
  ENDIF.


ENDFORM.                    " F_CREAR_GASTOS
*&---------------------------------------------------------------------*
*&      Form  F_CREAR_RESPUESTAS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f_crear_respuestas .

  REFRESH ts_f_respues.

  PERFORM f_exportar_datos TABLES ts_f_respues USING 'Respuestas'.

ENDFORM.                    " F_CREAR_RESPUESTAS
*&---------------------------------------------------------------------*
*&      Form  F_CREA_COMPLEMENTOS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f_crea_complementos .
  REFRESH ts_f_complem.

  PERFORM f_exportar_datos TABLES ts_f_complem USING 'Complementos'.
ENDFORM.                    " F_CREA_COMPLEMENTOS
*&---------------------------------------------------------------------*
*&      Form  F_ACTUALIZAR_FECHA_MIGRA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM f_actualizar_fecha_migra .
  DATA: wa_ranl TYPE y_ranl.
  CLEAR wa_ranl .

  LOOP AT ts_ranl INTO wa_ranl.
    UPDATE vdarl
    SET zzmigdate = sy-datum
    WHERE ranl EQ  wa_ranl-ranl
      AND bukrs EQ wa_ranl-bukrs.
  ENDLOOP.

ENDFORM.                    " F_ACTUALIZAR_FECHA_MIGRA
*&---------------------------------------------------------------------*
*&      Form  F_ELIMINA_POS_2_3
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      <--P_WA_F_NUCLEO_NUM_CASO  text
*----------------------------------------------------------------------*
FORM f_elimina_pos_2_3  CHANGING p_string.

  DATA wa_tam TYPE i.

  wa_tam = strlen( p_string ).

  IF wa_tam GT 4.

    CONCATENATE p_string(1)
                p_string+3
         INTO   p_string.

  ENDIF.

ENDFORM.                    " F_ELIMINA_POS_2_3
*&---------------------------------------------------------------------*
*&      Form  SB_OBTENER_ETNIA
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*      -->P_PARTNER  text
*      <--C_ETNIA  text
*----------------------------------------------------------------------*
FORM sb_obtener_etnia  USING    p_partner
                       CHANGING c_etnia.
  DATA: l_grp     TYPE bp3010-grp,
        l_partner TYPE bu_partner,
        ls_etnia  LIKE LINE OF ts_etnia.

  l_partner = p_partner.

  CALL FUNCTION 'CONVERSION_EXIT_ALPHA_INPUT'
    EXPORTING
      input  = l_partner
    IMPORTING
      output = l_partner.


  SELECT SINGLE grp
    INTO l_grp
  FROM bp3010
  WHERE partner = l_partner
    AND grp_typ = '911'.

  IF sy-subrc NE 0.
    RETURN.
  ENDIF.

  READ TABLE ts_etnia INTO ls_etnia WITH KEY grp = l_grp.
  IF sy-subrc = 0.
    c_etnia = ls_etnia-etnia.
    RETURN.
  ENDIF.

  SELECT SINGLE etnia
    INTO ls_etnia-etnia
  FROM zbptt_etnia
  WHERE grp = l_grp.
  IF sy-subrc = 0.
    c_etnia = ls_etnia-etnia.
    ls_etnia-grp = l_grp.
    APPEND ls_etnia TO ts_etnia.
  ENDIF.


*  CASE l_grp.
*    WHEN 001.
*      c_etnia = 'AFR'.
*    WHEN 002.
*      c_etnia = 'BLANC'.
*    WHEN 003.
*      c_etnia = 'CHINO'.
*    WHEN 004.
*      c_etnia = 'IND'.
*    WHEN 005.
*      c_etnia = 'MEZ'.
*    WHEN 006.
*      c_etnia = 'MUL'.
*    WHEN 007.
*      c_etnia = 'N/S'.
*    WHEN 008.
*      c_etnia = 'NING'.
*    WHEN OTHERS.
*      c_etnia = 'NING'.
*  ENDCASE.
ENDFORM.                    " SB_OBTENER_ETNIA
