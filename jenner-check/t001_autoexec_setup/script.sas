/* Adapted from Program/autoexec.sas (Progrm_Setup repo).
   The upstream autoexec is pure environment bootstrap for a Covance/D-Wise Late
   Phase study environment: it defines LIBNAMEs against an inaccessible &base2
   path, %includes site macros that live outside the repo, and sets a block of
   study-specific globals (protocol/sponsor identifiers, title/footnote
   variables, report formatting options) that every downstream TFL program in
   the study reads back out.

   This bundle reproduces that same setup pattern - study globals, a CRF
   libname pointed at a "stable" library the way autoexec.sas points
   libname crf at &base2/source/crf/&state, and the validvarname=upcase /
   missing=' ' / landscape options block - against a small mock CRF extract
   standing in for the inaccessible &base2 path, then drives a real PROC FREQ
   and PROC MEANS off it using the study's own title/footnote macro
   variables, exactly as autoexec.sas sets them up to be used. */

%global __protocol __sponsor;
%let __protocol = F60089IV101;
%let __sponsor  = Pierre Fabre Medicament;

/* mirrors: libname crf "&base2/source/crf/&state"; */
libname crf "%sysfunc(pathname(work))";

/* study title/footnote macro variables, same names autoexec.sas defines */
%let cvn_line1_head1 = %nrstr(DSUR);
%let cvn_line1_foot1 = %nrstr(Sources: F60089IV101 - Version Date: &sysdate9.);
%let bold_titles         = N;
%let align_title         = Left;
%let fnt_size_table      = 10pt;
%let max_percent_display = 100;

/* same options block as autoexec.sas (subset applicable outside the grid) */
options validvarname=upcase nodate nonumber orientation=landscape missing=' ';

data crf.demographics;
  length subjid $16 sex $1 country $2;
  input subjid $ age sex $ arm country $;
  datalines;
F60089IV101-001 45 M 1 FR
F60089IV101-002 52 F 2 FR
F60089IV101-003 38 M 1 DE
F60089IV101-004 61 F 3 DE
F60089IV101-005 29 M 2 FR
F60089IV101-006 47 F 1 ES
F60089IV101-007 55 M 3 FR
F60089IV101-008 33 F 2 DE
F60089IV101-009 64 M 1 ES
F60089IV101-010 41 F 3 FR
F60089IV101-011 58 M 2 DE
F60089IV101-012 36 F 1 ES
;
run;

title1 "&cvn_line1_head1 &__protocol";
title2 "&__sponsor";
footnote1 "&cvn_line1_foot1";

proc freq data=crf.demographics;
  tables arm*sex / norow nocol;
run;

proc means data=crf.demographics n mean std min max maxdec=1;
  class arm;
  var age;
run;

title;
footnote;
