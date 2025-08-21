/* Study Identifier: 000001004742                                                                   *
 * Development autoexec.sas for Covance Late Phase Programming Environment hosted by D-Wise    */

/* Define any non standard Data Libraries or Program Development / QC folders that are being   *
 * added for this project. All of the Standard Data Libraries and Program folder search paths  *
 * are already defined for this project.                                                       */

/* Define the status of the primary CRF data source (EDC or Oracle Clinical) as test or stable */

/*%let state = test;*/
/*%let state = stable ;*/

/* Use the macro variable &base2 for the path of any new data libraries                        *
 * Use the macro variable &base for the path of any new program folders to be added to the     *
 * sasautos macro search path. Note libnames are not required for program folders.             */

/* Add any Study specific libnames in the section below                                        */
/*%let state = test;*/
/*%let statedm = test;*/
/*%let sdtmspec = Pierre Fabre_F60089IV101-VERT-002_SDTM_Specification_v1.xlsx;*/
%let sdtmspec = Pierre Fabre_F60089IV101-VERT-002_SDTM_Specification_v6.xlsx;

%let adamspec = %str(Pierre Fabre_F60089IV101-VERT-002_ADAM_Specs_v2.xlsx);


%let state = stable ;
%let statedm = /*stable*/test ;
/*libname spec xlsx  "&base2./documentation/specs/sdtm/&sdtmspec.";*/
  libname  spec xlsx  "&base2./meta/&sdtmspec.";
  libname aspec  xlsx "&base2./meta/&adamspec." access=readonly;
  libname adamspec xlsx "&base2./meta/&adamspec." access=readonly; * Revise path;

libname glmac "/cvn/projects/prj/latephase/programs/repository/macro/global";
options mstored sasmstore=glmac ;
/*libname fmt  "&base2./catalog";*/

/*%include "&base./utils/fmt.sas";*/

* Add any Study specific options in the section below *;
OPTIONS nofmterr mautosource append=sasautos=(  sasautos util) nodate nobyline nonumber
	nonumber missing=' ' yearcutoff=1930 mrecall fmtsearch=( rawdata library sdtm work format fmt) 
	nocenter mergenoby=warn dkricond=warn dkrocond=warn msglevel=i 
	formchar='|----|+|---+=|-/\<>*' orientation=landscape Validvarname = upcase
	noquotelenmax;
OPTIONS mstored SASMSTORE=glmac;

libname crfdm "&base2/sourcedm/crf/&statedm";
libname crf "&base2/source/crf/&state";
/*libname edc "&base2/source/crf/&state";*/
libname edc "&base2/source/crf/&statedm";
libname adamr "&base2./datasets/adam/reduced";

***Add ECG libname for ecg data;
libname ecg "&base2/source/ecg";
%global ecgfilename;
%let ecgfilename = f60089iv101_clario_eg_20250707;

***Add PD libname for pd data;
%let pdfilename = %str(streaming-export-report-2025-07-30T09_19_37.xlsx);
libname pd xlsx  "&base2/source/pd/&pdfilename.";

***F60089IV101_QPS_MET_Lab***;
%let qps_met "&base2./source/qps/F60089IV101_QPS_MET_10jun2025.csv";

*******F60089IV101_QPS_HGF_LAB********;
%let qps_hgf "&base2./source/qps/F60089IV101_QPS_HGF_17jun2025.csv";

*******F60089IV101_QPS_ADA********;
%let qps_ada "&base2./source/qps/F60089IV101_QPS_ADA_22oct2024_T.csv";

*******F60089IV101_QPS_PK********;
%let qps_pk "&base2./source/qps/F60089IV101_QPS_PK_30jul2025_QC.csv";

***LB_ConversionFilev1.1****;
/*%let labconv "&base2./source/lab/LB_ConversionFilev1.1.xlsx";*/
%let labconv "&base2./source/lab/VERT_SI to Conventional Units_CNF_revPF.xlsx";


/* Add any Study specific libnames in the section below*/
%include "&base/prod/macro/m_logchk.sas";
%include "&base/prod/macro/m_printto.sas";
%include "&base/prod/macro_local/m_iso8601.sas";
/*%include "&base/prod/macro_local/mrpt_paging.sas";*/
%include "&base/prod/macro_local/m_stp_initialize.sas";
/*%include "&base/prod/macro_local/m_rpt_tmplt.sas";*/
%include "&base/qc/macro_local/idvars.sas";
%include "&base/qc/macro_local/qc_epoch.sas";
%include "&base/qc/macro_local/qc_sdtm_shell.sas";
%include "&base/qc/macro_local/qm_attrib3.sas";
%include "&base/qc/macro_local/qm_compare.sas";
%include "&base/qc/macro_local/qm_createsuppfinal.sas";
%include "&base/qc/macro_local/qm_dy.sas";
%include "&base/qc/macro_local/qm_isodat.sas";
%include "&base/qc/macro_local/qm_mctcae_v2.sas";
%include "&base/qc/macro_local/qm_trimlength.sas";

/* Add any Study specific options in the section below */
***COPY THE BELOW CODE INTO AUTOEXEC.SAS *****;
%global __protocol __sponsor;

%let __protocol = F60089IV101;
%let __sponsor = Pierre Fabre Medicament;
%global sdtmspec;
/*%let sdtmspec = Pierre Fabre_F60089IV101-VERT-002_SDTM_Specs_1.0.xlsx;*/
/*libname sdtmspec xlsx "&base2./documentation/Specification/SDTM/&sdtmspec.";*/

/*%global adamspec;*/
/*%let adamspec = %str(&base2./meta/ADaM Specification.xlsx);                              
/*libname aspec xlsx "&adamspec." access=readonly;    */

***Add COMPDIF libname for COMPDIF macro output;
*libname compdif "&base2./datasets/tfldata/compdif";

***Add UTILITY libname for utility SDTM datasets (i.e temp data used in other programs);
libname utility "&base2./datasets/sdtm/utility";

***Add SDTMR libname for reduced SDTM datasets (i.e prior to creating xpt);
libname sdtmr "&base2./datasets/sdtm/reduced";

%***Add ADAM and SDTM libnames for ADaM and SDTM datasets;
/*libname adam "&base2./datasets/adam";*/
/*libname sdtm "&base2./datasets/sdtm";*/

/* Add any Study specific options in the section below           */
filename util    "&base./utils";
filename prodmac "&base./prod/macro_local";
filename qcmac   "&base./qc/macro_local";

/*Reporting period (DBID)*/
%let rpot_prd_st = '03JUL2024'd;
%let rpot_prd_en = '02JUL2025'd;

/*Data cut off date*/
/*%let cutoff = 2024-07-03;*/
/*%let ctfdate = 03JUL2024 to 02JUL2025;*/
/*%let dbldate =NA ;/*rnunna_21APR2025*/*/;
%let dataextdt=03JUL2025; /*rnunna_21APR2025*/
/*rnunna_30APR2025*/
%global uerr uwarn unote cutdt cutoff;
   %let uerr  = %quote(USER_ERR:) ;
   %let uwarn = %quote(USER_WARN:) ;
   %let unote = %quote(USER_NOTE:) ;

*%let cutdt=10NOV2023;
%let cutoff = .;
/*%global task;*/

/*%let task = _task_dsur;*/

/* Study specific macro variables                                         						*/
%let cvn_line1_head1 	=%nrstr(DSUR);
/*%let cvn_line1_head1 	=;*/
%let cvn_line1_head2 	=;
%let cvn_line1_head3 	=;
%let cvn_line2_head1 	=;
%let cvn_line2_head2 	=;
%let cvn_line2_head3 	=;
%let cvn_line1_foot1 	=%nrstr(Sources: F60089IV101 - Version Date: &sysdate9. - File name: &Output_Name..rtf);
%let cvn_line1_foot2 	=;
%let cvn_line1_foot3 	=;
%let cvn_line2_foot1 	=%nrstr(Sources: Cut-off date: &dataextdt. - &adamdsn &adamdsdt - &_file. &sysdate9. );
%let cvn_line2_foot2 	=;
%let cvn_line2_foot3 	=;
%let emptylbl=%nrstr(No Data Available for This Report.);

/*Page &_p. of &npages.*/
%let cvn_template	=Ocean; 

/* Report/RTF layout specific macro variables                                         			*/
/*%let bold_titles=Y;*/
%let bold_titles=N;
/*%let align_title=Center;*/
%let align_title=Left;
%let fnt_size_table=10pt;
%let fnt_size_listing=6pt;
%let fnt_size_figure=8pt;


/* Treatment number for total column */
%let total_col_treatment_no=0 1 2 3 4 5 6 7;
%let UNIQUE_TREATMENT_NO=1 2 3 4 5 6 7;

/* TFL macro variables                                         									*/
%let max_percent_display = 100;
/*%let max_percent_display = 100.0;*/
%let percent_sign = Y;
/*%let percent_sign = N;*/
%let no_percent_display = 0;
/*%let no_percent_display = -;*/
/*%let no_percent_display = ---;*/
%let raw_decimal_precision = 3;
%let max_decimal_precision = 4;

/* Summary Level 1 Includes: Mean, Median, Quartiles, Percentiles                                     */
%let summ_decimal_level_1 = 1;
/*%let summ_decimal_level_1 = 2;*/

/* Summary Level 1 Includes: STD, SEM                                        						*/
%let summ_decimal_level_2 = 1;
/*%let summ_decimal_level_2 = 2;*/



*** Options ***;
options validvarname= upcase nodate nonumber orientation= landscape missing = '';
OPTIONS  mautosource  append=sasautos=( sasautos util prodmac qcmac)  nomprint;

*** ODS ***;
ods rtf close;
ods listing;
ods path reset;

*** assign logchk flag variables (standard for SAS Grid) ***;
%global uerr uwarn unote;
%let uerr  = %quote(USER_ERR:);
%let uwarn = %quote(USER_WARN:);
%let unote = %quote(USER_NOTE:);

/* [EF] PATH TO QC PROGRAMS */
%global qcpath pgmpath prgpth;
%let prgpth = &base./prod;
%let pgmpath = &base./prod;
%let qcpath = &base./qc;

/* [EF] ASSIGN MACRO VARIABLES WITH THE CORRECT NAMES FOR THE PROGRAMS, TABLES, LISTINGS, FIGURES, SDTM, & ADAM FOLDERS. */
/* MAKE SURE CASE IS CORRECT. */
/* %COMPDIF MACRO WILL USE THESE VALUES TO BUILD THE PATH FOR THE DIFF FILES TO BE WRITTEN */

%global qcfolder_tables qcfolder_listings qcfolder_figures qcfolder_sdtm qcfolder_adam;
%let qcfolder_tables   = tables;
%let qcfolder_listings = listings;
%let qcfolder_figures  = figures;
%let qcfolder_sdtm     = sdtm;
%let qcfolder_adam     = adam;

/*** Folder to store QC compare output. Used by macro COMPDIF in QC programs ***/

%let sdtmloc = &base./qc/datasets/sdtm/output; * SDTM;
%let adamloc = &base./qc/datasets/adam/output; * ADaM;
%let tabloc  = &base./qc/tfl/tables/output; * Tables;
%let lisloc  = &base./qc/tfl/listings/output; * Listings;
%let figloc  = &base./qc/tfl/figures/output; * Figures;
%let sdtmxpt  = %str(&base2./datasets/sdtm/define); * to store SDTM transport files;
%let adamxpt  = %str(&base2./datasets/adam/define);* to store ADaM transport files;

%put NOTE: End of study-level autoexec;
