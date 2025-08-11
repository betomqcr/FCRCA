*&---------------------------------------------------------------------*
*&  Include           ZCML_MIGRAR_CASOS_BANHVI_D
*&---------------------------------------------------------------------*



TABLES: vdarl, but000, but0id, zbp004eqtipoiden, zbp002eqniveledu,
       zbp003eqestcivil .


TYPES:    BEGIN OF y_alv,
           bukrs        TYPE  vdarl-bukrs,
           ranl         TYPE  vdarl-ranl,
           gsart        TYPE vdarl-gsart,
           zzfeformbono  TYPE vdarl-zzfeformbono,
           zzfeembono    TYPE vdarl-zzfeembono,
           idnumber     TYPE but0id-idnumber,
           name(120)         TYPE c,
           zzbonomax    TYPE vdarl-zzbonomax,
           rdarnehm     TYPE vdarl-rdarnehm,
           fiscal       TYPE vdarl-zzfiscal,
           notario      TYPE vdarl-zznotario,
           prorespon    TYPE vdarl-zzprorespon,
           trasocial    TYPE vdarl-zztrasocial,
           analista     TYPE vdarl-zzanalista,
           derf         TYPE vdarl-derf,
           estrato      TYPE vdarl-zzestrato,
           bp_constructora TYPE vdarl-bp_constructora ,
           select       TYPE c,
         END OF y_alv,

         BEGIN OF y_operacion,
           bukrs        TYPE vdarl-bukrs,
           ranl         TYPE  vdarl-ranl,
           gsart        TYPE vdarl-gsart,
           zzfeformbono  TYPE vdarl-zzfeformbono,
           zzfeembono    TYPE vdarl-zzfeembono,
           idnumber     TYPE but0id-idnumber,
           name_last    TYPE but000-name_last,
           name_lst2    TYPE but000-name_lst2,
           name_first   TYPE but000-name_first,
           name_org1    TYPE but000-name_org1,
           zzbonomax    TYPE vdarl-zzbonomax,
           type         TYPE but000-type,
           rdarnehm     TYPE vdarl-rdarnehm,
** datos para las profesio
           fiscal       TYPE vdarl-zzfiscal,
           notario      TYPE vdarl-zznotario,
           prorespon    TYPE vdarl-zzprorespon,
           trasocial    TYPE vdarl-zztrasocial,
           analista     TYPE vdarl-zzanalista,
           derf         TYPE vdarl-derf,
           estrato      TYPE vdarl-zzestrato,
           bp_constructora TYPE vdarl-bp_constructora,
         END OF y_operacion,

        BEGIN OF y_persona,
            partner      TYPE but000-partner,
            id_persona   TYPE but0id-idnumber, " di persona
            genero_m     TYPE but000-xsexm,  " sexo masculino
            genero_f     TYPE but000-xsexf,   " sexo femenino
            name_last    TYPE but000-name_last, " 1 apellido
            name_lst2    TYPE but000-name_lst2, " 2 apellido
            name_first   TYPE but000-name_first,  " nombre
            name_org1    TYPE but000-name_org1,   " Nombre organización
            observa      TYPE bp3010-frt,         " Observaciones
            fe_naci      TYPE but000-birthdt,      " fecha de nacimiento
            te_ident     TYPE but0id-type,
            te_nivel     TYPE bp3010-grp,
            te_estcivil  TYPE zbp003eqestcivil-cod_banhvi,
            type         TYPE but000-type,
           END OF y_persona,
*** codigos de quivalencia de nivel educativo de banhvi
           BEGIN OF y_zbpniveledu,
             cod_sap TYPE zbp002eqniveledu-cod_sap,
             cod_banhvi TYPE zbp002eqniveledu-cod_banhvi,
             END OF y_zbpniveledu,
*** codigos de equivalencia de tipo de identificacion
           BEGIN OF y_zbptipoiden,
             cod_sap  TYPE zbp004eqtipoiden-cod_sap,
             cod_banhvi TYPE zbp004eqtipoiden-cod_banhvi,
             END OF y_zbptipoiden,
*** codigos de equivalencia de estado civil
           BEGIN OF y_zbpestcivil,
             cod_sap TYPE zbp003eqestcivil-cod_sap,
             cod_banhvi TYPE zbp003eqestcivil-cod_banhvi,
             END OF y_zbpestcivil,

           BEGIN OF y_bp,
             partner TYPE but000-partner,
           END OF y_bp,



           BEGIN OF y_ranl,
              bukrs TYPE vdarl-bukrs,
              ranl TYPE vdarl-ranl,
             END OF y_ranl,
*** estructura para el archivo de personas
           BEGIN OF y_f_persona,
                id_persona   TYPE but0id-idnumber, " di persona
                tg_identi(4)    TYPE c,
                te_ident     TYPE zbp004eqtipoiden-cod_banhvi," tipo de identificacion
                tg_nivel    TYPE zparambanhvi-valor,
                te_nivel     TYPE zbp002eqniveledu-cod_banhvi,  " nivel educativo
                tg_genero  TYPE zparambanhvi-valor,
                te_genero(2)  TYPE c, " genero
                tg_estcivil(4)  TYPE c,
                te_estcivil   TYPE zbp003eqestcivil-cod_banhvi, " estado civil
                cg_actividad  TYPE c,
                ce_actividad  TYPE c,
                nom_persona(60) TYPE c, "nombre de la persona
                observa      TYPE bp3010-frt,         " Observaciones
                id_padron     TYPE c,
                fe_naci      TYPE but000-birthdt,      " fecha de nacimiento
             END OF y_f_persona,

             BEGIN OF y_profesio,
                 te_profe  TYPE bp3010-grp, " tipo de profesion
                 id_profe  TYPE bp3010-frt,
                 ind_sugef TYPE  bp3010-grp,
                 te_estado_sugef TYPE  bp3010-grp,
                 name_last    TYPE but000-name_last, " 1 apellido
                 name_lst2    TYPE but000-name_lst2, " 2 apellido
                 name_first   TYPE but000-name_first,  " nombre
                 name_org1    TYPE but000-name_org1,   " Nombre organización
                 type         TYPE but000-type,
                 partner      TYPE but000-partner,
               END OF y_profesio,

              BEGIN OF y_f_profesio,

                  id_profe  TYPE but0id-idnumber, "nuevo
                  ind_sugef(1), "nuevo
                  tg_estado_sugef(4),
                  te_estado_sugef(4),

                  tg_profe(4)  TYPE c,
                  te_profe  TYPE zbp001eqtipoprof-cod_banhvi,"
                  id_profecarnet  TYPE but0id-idnumber,

                END OF y_f_profesio,

*             BEGIN OF y_f_profesio,
*                  tg_profe(4)  TYPE c,
*                  te_profe  TYPE zbp001eqtipoprof-cod_banhvi," tipo de profesional
*                  id_profe  TYPE but0id-idnumber, " numero de carnet del profesional
*                  nom_profe(60)   TYPE c, " nombre de profesional
*                END OF y_f_profesio,
*** tipo de profesional
              BEGIN OF y_zbptipoprofe,
                cod_sap TYPE zbp001eqtipoprof-cod_sap,
                cod_banhvi TYPE zbp001eqtipoprof-cod_banhvi,
             END OF y_zbptipoprofe,

             BEGIN OF y_f_estado,
                num_caso(113)     TYPE c,
                num_linea         TYPE c,
                tg_estado_caso(4) TYPE c,
                te_estado_caso(2) TYPE c,
                fech_est(8)       TYPE c,
               END OF y_f_estado,
** CASOS
               BEGIN OF y_caso,
                  te_proposito    TYPE zbp005eqpropos-cod_banhvi,
                  te_postulacion  TYPE zproyectos-postulacion,
                  te_programa_fin TYPE zbp006eqprogram-cod_banhvi,
                  te_garantia     TYPE zcmtipmitriesg-cod_banhvi,
                  transpzone    TYPE adrc-transpzone,
                  ranl      TYPE vdarl-ranl,
                  cedula      TYPE but0id-idnumber,
                  amnt_ig      TYPE bp3100-amnt,
                  amnt_de       TYPE bp3100-amnt,
                  id_estrato      TYPE vdarl-zzestrato,
                  te_ing_enti     TYPE bp3010-grp,
                  id_ing_enti     TYPE bp3010-partner,
                  te_anal_enti    TYPE vdarl-zzanalista,
                  fec_ana_enti    TYPE vdarl-derf,
                  gsart           TYPE vdarl-gsart,
                  des_dir_exact   TYPE adrc-street,
                  zzbonoant      TYPE  vdarl-zzbonoant,
                  zznombre       TYPE vdarl-zznombre,
                END OF   y_caso,

               BEGIN OF y_f_caso,
                 num_caso(113)   TYPE c, "1
                 num_entidad     TYPE zparambanhvi-valor, "2
                 tg_prioridad    TYPE zparambanhvi-valor, "3
                 te_prioridad    TYPE zparambanhvi-valor,"4
                 tg_solicitud    TYPE zparambanhvi-valor,"5
                 te_solicitud    TYPE zparambanhvi-valor,"6
                 tg_proposito    TYPE zparambanhvi-valor,"7
                 te_proposito    TYPE zbp005eqpropos-cod_banhvi,"8
                 tg_postulacion  TYPE zparambanhvi-valor,"9
                 te_postulacion  TYPE zproyectos-postulacion,"10
                 tg_programa_fin TYPE zparambanhvi-valor,"11
                 te_programa_fin TYPE zbp006eqprogram-cod_banhvi,"12
                 tg_estado_caso  TYPE zparambanhvi-valor,"13
                 te_estado_caso  TYPE zparambanhvi-valor,"14
                 tg_garantia     TYPE zparambanhvi-valor,"15
                 te_garantia     TYPE zcmtipmitriesg-cod_banhvi,  " ********************* falta por definir"16
                 num_provincia(2) TYPE c,"17
                 num_canton(2)    TYPE c,"18
                 num_distrito(2)  TYPE c,"19
                 num_solicitud    TYPE vdarl-ranl,"20
                 id_person_head   TYPE but0id-idnumber,"21
                 mto_ingr_nucl    TYPE string, " bp3100-amnt, " total de ingresos del nucleo familiar"22
                 cg_aprob_entid   TYPE zparambanhvi-valor,  " ********************* falta por definir"23
                 mto_deud_nucl    TYPE string, " bp3100-amnt,  " total de deudas nucleo"24
                 ce_aprob_enti(26) TYPE c,"25
                 id_estrato       TYPE string, " vdarl-zzestrato,"26
                 tg_ing_enti(4)      TYPE c,"27
                 te_ing_enti      TYPE zbp001eqtipoprof-cod_banhvi,  "bp3010-grp,"28
                 num_fuent_fond   TYPE zparambanhvi-valor,"29
                 id_ing_enti      TYPE bp3010-frt,"30
                 tg_cont_enti     TYPE zparambanhvi-valor,"31
                 te_cont_enti     TYPE zparambanhvi-valor,"32
                 id_cont_enti     TYPE zparambanhvi-valor,"33
                 tg_anal_enti     TYPE zparambanhvi-valor,"34
                 te_anal_enti     TYPE vdarl-zzanalista,"35
                 id_anal_enti     TYPE vdarl-zzanalista,"36
                 ind_sele_pobla   TYPE zparambanhvi-valor,"37
                 num_proyecto(10) TYPE c,"38
*Se debe de agregar en la posición 39 en el documento Casos, el número de bono respectivo al ítem anterior. (ZCML01)
                 zzbonoant(12),"39
                num_caso_ant(10) TYPE c,"40
                num_asie_gen(6)  TYPE c,"41
                fec_ana_enti     TYPE vdarl-derf,"42
                fec_form_enti    TYPE sy-datum,"43
                fec_apro_enti    TYPE vdarl-derf,"44
                fec_pres_form    TYPE sy-datum,"45
                fec_firm_soli    TYPE vdarl-derf,"46
                fec_inspeccion   TYPE sy-datum,"47
                fec_rev_recep    TYPE sy-datum,"48
                des_dir_exact    TYPE c LENGTH 60,   " ********************* falta por definir"49
                cont_muestra(3)  TYPE c,"50
                num_param        TYPE zparambanhvi-valor,"51
                cant_aulas(2)    TYPE c,"52
                mto_gast_pia     TYPE string,"53
                prg_avancem      TYPE c ,"55
                zzprecario        TYPE vdarl-zzprecario,
                vacio      TYPE c ,"56
                END OF y_f_caso,

BEGIN OF y_f_operacio,
 num_caso(113)   TYPE c,
 tg_periodici(4)  TYPE c,
 te_periodici     TYPE c, "vzzkopo-ammrhy,
 tg_tipo_cuota    TYPE zparambanhvi-valor,
 te_tipo_cuota    TYPE zparambanhvi-valor,
 mto_solucion     TYPE string,
 porc_cuota_ing   TYPE string,
 num_plazo(3)     TYPE c,
 num_tasa_int(13)  TYPE c,
 num_cuotas(4)    TYPE c,
 mto_cred_base    TYPE string,
 mto_cuota_ini    TYPE string,
 mto_aporte_cli   TYPE string,
 mto_bono         TYPE string,
 mto_girado       TYPE zparambanhvi-valor,
 mto_remanente    TYPE c, " por definir
 mto_int_reman    TYPE zparambanhvi-valor,
 mto_comision     TYPE zparambanhvi-valor,
 mto_devuelto     TYPE zparambanhvi-valor,
 fec_emision_bo   TYPE sy-datum,
 fec_pago_bono    TYPE sy-datum,
 fec_pago_reman   TYPE sy-datum,
 mto_hipoteca     TYPE string,
 mto_util_reman   TYPE string,
END OF y_f_operacio,

BEGIN OF y_operacio,
   bukrs         TYPE vdarl-bukrs,
   ranl          TYPE vdarl-ranl,
   bonomax       TYPE vdarl-zzbonomax,
   montoahorro   TYPE vdarl-zzmontoahorro,
   montoaporte   TYPE vdarl-zzmontoaporte,
   bzusage       TYPE vdarl-bzusage,
   cuotaing      TYPE vdarl-zzcuotaing,
   ammrhy        TYPE vzzkopo-ammrhy,  " periodicidad
   pkond         TYPE vzzkopo-pkond,   " tasa
   defsz         TYPE vzzkoko-defsz,  " fijo hasta
   dguel_kk      TYPE vzzkoko-dguel_kk, " inicio de valor de condicion
   plazo         TYPE vdarl-zzplazo,    " plazo
   bkond         TYPE vzzkopo-bkond,   " mto cuota inicial
*                    sbewart       type vdbepp-sbewart,   " clase de movimiento
*                    bnwhr         type vdbepp-bnwhr,     " importe nominal
  END OF y_operacio,

  BEGIN OF y_log,
      bukrs TYPE vdarl-bukrs,
      ranl TYPE vdarl-ranl,
      archi(15)   TYPE c,
      descrip(100)  TYPE c,
    END OF y_log,

BEGIN OF y_f_doc,
     num_caso(113)  TYPE c,"1
     tg_contacto(4) TYPE c,
     tipo_contacto(6) TYPE c,
     contacto_tel(10) TYPE c,
     contacto_email(100) TYPE c,
     nombre_contacto(90) TYPE c,
   END OF y_f_doc,


 BEGIN OF y_f_nucleo,
     num_caso(113) TYPE c,"1
     id_persona    TYPE but0id-idnumber,"2
     tg_parentesco TYPE zparambanhvi-valor,"3
     te_parentesco TYPE c LENGTH 2,"4
     tg_est_person TYPE zparambanhvi-valor,"5
     te_est_person TYPE zparambanhvi-valor,"6
     id_tipo_deu   TYPE c,"7
     ind_impedi_fi TYPE c,"8
     mto_ingresos(18)  TYPE c,"9
     mto_deu_compr(18) TYPE c,"10
     id_posee_ingr TYPE c,"11
     terminacion_cedula TYPE c,"12
     mto_ingresos_netos(18)  TYPE c,"13
     fecha_vencimiento_id(8),"14
     tg_categoria(4),"15
     te_categoria(2),"16
     te_pais(3),"17
     etnia         TYPE c LENGTH 5,
   END OF y_f_nucleo,

 BEGIN OF y_nucleo,
     bukrs   TYPE vdarl-bukrs,"1
     ranl   TYPE vdarl-ranl,"2
     te_parentesco TYPE zbp010eqparentes-te_parentesco,"3
     rdarnehm    TYPE vdarl-rdarnehm,"4
     id_persona TYPE but0id-idnumber,"5
     valid_date_from TYPE but0id-valid_date_from,"5
     natio          TYPE but000-natio,
     name_last      TYPE but000-name_last,
     name_lst2      TYPE but000-name_lst2 ,
     name_first     TYPE but000-name_first,
     ind_impe_fis   TYPE bp3010-grp,"6
     mto_ingresos   TYPE bp3100-amnt,"7
     mto_deu_compro TYPE bp3100-amnt,"8
     partner        TYPE but050-partner2,"9
     mto_neto       TYPE bp3100-amnt,"8
     etnia          TYPE char5,
   END OF y_nucleo,

 BEGIN  OF   y_f_lote,
    num_caso(113)    TYPE c,"1
    id_lote_caso     TYPE zparambanhvi-valor,"2
    tg_estado_lote   TYPE zparambanhvi-valor,"3
    te_estado_lote   TYPE zparambanhvi-valor,"4
    num_finca        TYPE zcmgarantia-numerofinca,"5
    num_tomo         TYPE zcmgarantia-tomo,"6
    num_folio        TYPE zcmgarantia-folio,"7
    num_asiento      TYPE zcmgarantia-asiento,"8
    num_provincia(2) TYPE c,"9
    num_canton(2)    TYPE c,"10
    num_distrito(2)  TYPE c,"11
    des_dir_exacta   TYPE zcmgarantia-direcexacta,"12
    num_lote         TYPE zcmgarantreal-numlote,"13
    area_lote(11)    TYPE c,"14
    mto_costo_metro(19) TYPE c,"15
    mto_valor_tasado(19) TYPE c,"16
    mto_valor_venta(16)  TYPE c,"17
    num_plano_catas  TYPE zcmgarantia-planocatastro,"18
    ind_consolidado  TYPE zparambanhvi-valor,"19
    id_art_10        TYPE zparambanhvi-valor,"20
    poblado(3)             TYPE c,"22
   END OF   y_f_lote,
 BEGIN OF y_lote,
     bukrs       TYPE vdarl-bukrs,
     ranl        TYPE vdarl-ranl,
     num_finca   TYPE zcmgarantia-numerofinca,
     num_tomo    TYPE zcmgarantia-tomo,
     num_folio   TYPE zcmgarantia-folio,
     num_asiento TYPE zcmgarantia-asiento,
     ubicacion   TYPE zcmgarantia-ubicacion,
     direccion   TYPE zcmgarantia-direcexacta,
     num_lote    TYPE zcmgarantreal-numlote,
     area_lote   TYPE zcmgarantreal-arealote,
     mto_cost_mt TYPE zcmgarantreal-costlotmtr2,
     mto_val_tas TYPE zcmgarantreal-mtotasnoterreno,
     mto_val_vent TYPE vdarl-zzmcompvent,
     num_plano   TYPE zcmgarantia-planocatastro,
     zubicacionp  TYPE zcmgarantia-zubicacionp,
     zpoblado     TYPE zcmgarantia-zpoblado,
     id_art_10    TYPE zcmgarantia-id_art_10,
   END OF y_lote,

 BEGIN OF y_f_construc,
     num_caso(113)       TYPE c,
     id_construccion     TYPE zparambanhvi-valor,
     tg_estado_constr    TYPE zparambanhvi-valor,
     te_estado_constr    TYPE zparambanhvi-valor,
     area_constr(11)     TYPE c,   "zcmgarantreal-areaconst,
     mto_costo_metro(19) TYPE c,   "zcmgarantreal-costconstmtr2,
     mto_tas_constr(19)  TYPE c,   "zcmgarantreal-mtotasterreno,
     mto_vent_constr(16) TYPE c,   "vdarl-zzmcompvent,
     plano_prototipo     TYPE zparambanhvi-valor,
     tg_resp_civil       TYPE zparambanhvi-valor,
     te_resp_civil       TYPE zbp001eqtipoprof-cod_banhvi,  "bp3010-grp,
     id_resp_civil       TYPE bp3010-frt,
     bonopatio(1)        TYPE c,   "vdarl-zzprograma
     jefe_familia       TYPE c,
     tg_constructora(4),
     te_constructora(6),
     id_constructora(20),

   END OF y_f_construc,
 BEGIN  OF y_construc,
     bukrs               TYPE vdarl-bukrs,
     ranl                TYPE vdarl-ranl,
     zzprograma          TYPE vdarl-zzprograma,
     area_constr         TYPE zcmgarantreal-areaconst,
     mto_costo_metro     TYPE zcmgarantreal-costconstmtr2,
     mto_tas_constr      TYPE zcmgarantreal-mtotasterreno,
     mto_vent_constr     TYPE vdarl-zzmcompvent,
     proposito   TYPE vdarl-zzproposito,
     presingastos  TYPE vdarl-zzpresingastos,
     tg_constructora   TYPE vdarl-tg_constructora ,
     te_constructora  TYPE vdarl-te_constructora ,
     jefe_familia  TYPE vdarl-jefe_familia,
     id_constructora  TYPE vdarl-id_constructora,
     te_resp_civil  TYPE bp3010-partner,
     te_profe       TYPE bp3010-grp, " tipo de profesion
*
*                      te_resp_civil       type bp3010-grp,
*                      id_resp_civil       type bp3010-frt,  " se parametrizo por un valor fijo
   END  OF y_construc,
BEGIN OF y_f_pieza,
     num_caso(113)       TYPE c,
     id_construc         TYPE zparambanhvi-valor,
     cg_pieza            TYPE zparambanhvi-valor,
     ce_pieza            TYPE zbp008eqpiezas-cod_banhvi,
     cant_pieza(2)       TYPE c,
  END OF y_f_pieza,
  BEGIN OF y_f_acabado,
     num_caso(113)       TYPE c,
     id_construc         TYPE zparambanhvi-valor,
     cg_sist_construc    TYPE zparambanhvi-valor,
     ce_sist_construc    TYPE zbp009eqacabados-cod_banhvi,
     cg_acabado          TYPE zparambanhvi-valor,
     ce_acabado          TYPE zbp009eqacabados-subcod_banhvi,
   END OF y_f_acabado,
  BEGIN OF y_f_aporte,
    num_caso(113)        TYPE c,
    tg_tipo_aporte       TYPE zparambanhvi-valor,
    te_tipo_aporte(6)    TYPE c,
    mto_aporte(16)       TYPE c,
    END OF y_f_aporte,
  BEGIN OF y_aporte,
    bukrs                TYPE vdarl-bukrs,
    ranl                 TYPE vdarl-ranl,
    mto_aporte           TYPE vdarl-zzmontoaporte,
  END OF y_aporte,
  BEGIN OF y_gasto,
     bukrs               TYPE vdarl-bukrs,
     ranl                TYPE vdarl-ranl,
     gsart               TYPE vdarl-gsart,
     eq_propo            TYPE zbp005eqpropos-cod_banhvi,
*                      proposito           type vdarl-zzproposito,
     te_gasto_cierre     TYPE zbp007eqtipgas-cod_banhvi,
     mto_gasto_cierre    TYPE vzzkopo-bkond,
    END OF y_gasto,
  BEGIN OF y_f_gasto,
    num_caso(113)        TYPE c,
    tg_gasto_cierre      TYPE zparambanhvi-valor,
    te_gasto_cierre      TYPE zbp007eqtipgas-cod_banhvi,
    mto_gasto_cierre(16) TYPE c,
    ind_costeo           TYPE c,
    END OF y_f_gasto,

    BEGIN OF y_telefono,
      contacto_tel(10) TYPE c,
    END OF y_telefono.

DATA: ti_telefono TYPE TABLE OF y_telefono WITH HEADER LINE.

DATA bp TYPE    y_bp.

DATA:      fecha_vencimiento_id2 TYPE sy-datum.

*}                                                                       *

*$*$********************************************************************
*$*$    CONSTANTES GLOBALES                                            *
*$*$    NOMEMCLATURA: "C_NOMBRE"                                       *
*$*$********************************************************************
*{                                                                     *

*}                                                                     *

*$*$********************************************************************
*$*$   VARIABLES GLOBALES                                              *
*$*$    NOMENCLATURA: "W_NOMBRE"                                       *
*$*$********************************************************************
*{                                                                     *


DATA:
     w_fieldcat   TYPE slis_t_fieldcat_alv,
     w_lv_repid   TYPE sy-repid,
     w_t_events   TYPE slis_t_event,              " Eventos.
     w_gt_header  TYPE slis_t_listheader,    " Tabla con el Título y el Logo
     w_layout     TYPE slis_layout_alv,
     w_header     TYPE slis_listheader.      " Work Area con el Título




*}                                                                     *

*$*$********************************************************************
*$*$    ESTRUCTURAS GLOBALES                                           *
*$*$    NOMENCLATURA: "E_NOMBRE"                                       *
*$*$********************************************************************
*{                                                                     *

*}                                                                     *

*$*$********************************************************************
*$*$    TABLAS INTERNAS GLOBALES (CON ESTRUCTURA INCLUDE)              *
*$*$    NOMENCLATURA: "I_NOMBRE"                                       *
*$*$********************************************************************
*{                                                                     *
DATA: gd_path TYPE string VALUE 'C:\'.

DATA: gd_path_a TYPE localfile.
DATA filetable TYPE filetable.
DATA rc TYPE i.

DATA: wa_alv TYPE y_alv,
      wa_operacion TYPE y_operacion,
      wa_bp TYPE but000-partner,
      wa_niveledu   TYPE y_zbpniveledu,
      wa_tipidenti  TYPE y_zbptipoiden,
      wa_estcivil   TYPE y_zbpestcivil ,
      wa_f_persona  TYPE y_f_persona,
      wa_string     TYPE string ,
      wa_profe_bp   TYPE but000-partner,
      wa_bp_constructora TYPE but000-partner,
      wa_f_profesio   TYPE y_f_profesio,
      wa_tipprofesio TYPE y_zbptipoprofe,
      wa_f_estado   TYPE y_f_estado,
      wa_f_caso      TYPE y_f_caso,
      wa_f_operacio   TYPE y_f_operacio,
      wa_f_nucleo     TYPE y_f_nucleo,
      wa_f_doc        TYPE y_f_doc,
      wa_f_lote       TYPE y_f_lote,
      wa_f_construc   TYPE y_f_construc,
      wa_f_pieza      TYPE y_f_pieza,
      wa_f_acabado    TYPE y_f_acabado,
      wa_nucleo      TYPE y_nucleo,
      wa_f_aporte    TYPE y_f_aporte,
      wa_f_gasto      TYPE y_f_gasto,
      wa_log        TYPE y_log,
      wa_zvdarl     TYPE zvdarl.


DATA: wa_zpoblado TYPE TABLE OF zpoblados WITH HEADER LINE,
      zpo TYPE string.

DATA:       ta_bapiadtel TYPE TABLE OF bapiadtel,
             wa_bapiadtel TYPE bapiadtel,
             ta_bapiadfax TYPE TABLE OF bapiadfax,
             wa_bapiadfax TYPE bapiadfax,
             ta_bapiadsmtp TYPE TABLE OF bapiadsmtp,
             wa_bapiadsmtp TYPE bapiadsmtp.


*}                                                                     *

*$*$********************************************************************
*$*$    TABLAS INTERNAS GLOBALES (ESTRUCTURA PERSONALIZADA)            *
*$*$    NOMENCLATURA: "T_NOMBRE"                                       *
*$*$********************************************************************
*{


DATA: wa_name1 TYPE bu_mcname1,
        wa_name2 TYPE bu_mcname1.


DATA: ts_alv TYPE STANDARD TABLE OF y_alv,
      ts_operaciones TYPE STANDARD TABLE OF y_operacion,
      ts_bp   TYPE STANDARD TABLE OF y_bp WITH HEADER LINE,
      ts_bp_grpfam TYPE STANDARD TABLE OF y_bp,
      ts_personas TYPE STANDARD TABLE OF y_persona,
      ts_niveledus TYPE STANDARD TABLE OF y_zbpniveledu,
      ts_tipidentis TYPE STANDARD TABLE OF y_zbptipoiden,
      ts_estcivils  TYPE STANDARD TABLE OF y_zbpestcivil,
      ts_f_personas TYPE STANDARD TABLE OF  string ,
      ts_profe_bps  TYPE STANDARD TABLE OF y_bp,
      ts_profesios  TYPE STANDARD TABLE OF y_profesio,
      ts_tipoprofes TYPE STANDARD TABLE OF y_zbptipoprofe,
      ts_f_profesios TYPE STANDARD TABLE OF string,
      ts_f_estados   TYPE STANDARD TABLE OF string,
      ts_ranl        TYPE STANDARD TABLE OF y_ranl,
      ts_casos       TYPE STANDARD TABLE OF y_caso,
      ts_f_casos     TYPE STANDARD TABLE OF string,
      ts_parambanhvi TYPE STANDARD TABLE OF zparambanhvi WITH HEADER LINE,
      ts_operacio    TYPE STANDARD TABLE OF y_operacio,
      ts_vdarl       TYPE STANDARD TABLE OF vdarl,
      ts_cuotas      TYPE STANDARD TABLE OF zcml_cuota,
      ts_f_operacio  TYPE STANDARD TABLE OF string,
      ts_nucleos     TYPE STANDARD TABLE OF y_nucleo,
      ts_f_nucleos   TYPE STANDARD TABLE OF string,
      ts_f_documentos   TYPE STANDARD TABLE OF string,
      ts_f_lotes     TYPE STANDARD TABLE OF string,
      ts_lotes       TYPE STANDARD TABLE OF y_lote,
      ts_construc    TYPE STANDARD TABLE OF y_construc,
      ts_f_construc  TYPE STANDARD TABLE OF string,
      ts_f_piezas    TYPE STANDARD TABLE OF string,
      ts_eqpiezas    TYPE STANDARD TABLE OF zbp008eqpiezas,
      ts_f_acabados  TYPE STANDARD TABLE OF string,
      ts_eqacabados  TYPE STANDARD TABLE OF zbp009eqacabados,
      ts_aportes     TYPE STANDARD TABLE OF y_aporte,
      ts_f_aportes   TYPE STANDARD TABLE OF string,
      ts_gastos      TYPE STANDARD TABLE OF y_gasto,
      ts_etnia       TYPE STANDARD TABLE OF zbptt_etnia,
      ts_f_gastos    TYPE STANDARD TABLE OF string,
      ts_f_respues   TYPE STANDARD TABLE OF string,
      ts_f_complem   TYPE STANDARD TABLE OF string,
      ts_log         TYPE STANDARD TABLE OF y_log.


*}                                                                     *

*$*$********************************************************************
*$*$    RANGOS GLOBALES                                                *
*$*$    NOMENCLATURA: "R_NOMBRE"                                       *
*$*$********************************************************************
*{                                                                     *

*}                                                                     *

*$*$********************************************************************
*$*$    FIELD-GROUPS                                                   *
*$*$    NOMENCLATURA: "G_NOMBRE"                                       *
*$*$********************************************************************
*{                                                                     *

*}                                                                     *

*$*$********************************************************************
*$*$    MACROS                                                         *
*$*$    NOMENCLATURA: "M_NOMBRE"                                       *
*$*$********************************************************************
*{                                                                     *

*}                                                                     *

*$*$********************************************************************
*$*$    FIELD-SYMBOLS GLOBALES                                         *
*$*$    NOMENCLATURA: "<FS_NOMBRE>"                                    *
*$*$********************************************************************
*{                                                                     *

FIELD-SYMBOLS:  <fs_operacion> TYPE y_operacion,
                <fs_alv>       TYPE y_alv,
                <fs_niveledu>   TYPE y_zbpniveledu,
                <fs_tipidenti>  TYPE y_zbptipoiden,
                <fs_estcivil>   TYPE y_zbpestcivil,
                <fs_persona>    TYPE y_persona ,
                <fs_profe_bp>   TYPE y_bp,
                <fs_profesio>   TYPE y_profesio,
                <fs_tipoprofe>  TYPE y_zbptipoprofe,
                <fs_caso>       TYPE y_caso,
                <fs_parambanhvi> TYPE zparambanhvi,
                <fs_operacio>    TYPE y_operacio,
                <fs_nucleo>     TYPE y_nucleo,
                <fs_lote>       TYPE y_lote,
                <fs_ranl>       TYPE y_ranl,
                <fs_cuota>       TYPE zcml_cuota,
                <fs_eqpieza>     TYPE zbp008eqpiezas,
                <fs_eqacabado>   TYPE zbp009eqacabados,
                <fs_aporte>      TYPE y_aporte,
                <fs_gasto>        TYPE y_gasto,
                <fs_construc>   TYPE y_construc.



*}                                                                     *

*$*$********************************************************************
*$*$    CLASES                                                         *
*$*$    NOMENCLATURA: "OB_NOMBRE"                                      *
*$*$********************************************************************
*{                                                                     *

*}                                                                     *

*$*$********************************************************************
*$*$    PARAMETERS & SELECT-OPTIONS                                    *
*$*$    NOMENCLATURA: "P_NAME" & "S_NAME"                              *
*$*$********************************************************************
*{                                                                     *
SELECTION-SCREEN BEGIN OF BLOCK 1 WITH FRAME TITLE text-074.

SELECT-OPTIONS: p_orgcol FOR vdarl-zzorgcolab MATCHCODE OBJECT zbupa_org ,
                p_analis FOR vdarl-zzanalista MATCHCODE OBJECT zbupa_analista_v2,
                p_derf   FOR vdarl-derf,
                p_ranl   FOR vdarl-ranl.
PARAMETERS p_chkbox AS CHECKBOX DEFAULT 'X'.
SELECTION-SCREEN END OF BLOCK 1.

SELECTION-SCREEN BEGIN OF BLOCK 2 WITH FRAME TITLE text-001.

PARAMETERS: p_path LIKE rlgrap-filename DEFAULT 'C:\'.

SELECTION-SCREEN END OF BLOCK 2.