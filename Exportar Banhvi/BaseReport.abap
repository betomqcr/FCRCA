REPORT  zcml_migrar_casos_banhvi.
TYPE-POOLS: slis.

*$*$********************************************************************
*$*$    FECHA DE CREACION : 31/12/2012                                 *
*$*$    AUTOR             : CARLOS ALPIZAR (CALPIZAR)                  *
*$*$    DESCRIPCION       : Crear un programa que genere los archivos  *
*$*$                        para la migración de caso BANHVI            *
*$*$********************************************************************

INCLUDE zcml_migrar_casos_banhvi_d.
INCLUDE zcml_migrar_casos_banhvi_p.

INITIALIZATION.
  w_lv_repid = sy-repid.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_path.
  CALL METHOD cl_gui_frontend_services=>directory_browse " DIRECTORY_BROWSE
    EXPORTING
      window_title    = 'Seleccione una carpeta'
      initial_folder  = gd_path
    CHANGING
      selected_folder = gd_path .
  CALL METHOD cl_gui_cfw=>flush.
  p_path = gd_path.


START-OF-SELECTION.

  PERFORM f_obtener_datos.
  PERFORM f_cargar_fieldcat  TABLES w_fieldcat.
  PERFORM f_layout.


END-OF-SELECTION.
