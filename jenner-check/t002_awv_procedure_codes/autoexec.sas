/* autoexec for t002_awv_procedure_codes
   Builds small synthetic HCPCS claim-line extracts shaped like
   extracts.car_hcpcs2013/2014 and extracts.op_hcpcs2013/2014 (the carrier
   and outpatient claim types the adapted script processes). bene_id,
   claim_id, and dates below are entirely fabricated for this bundle; the
   HCPCS codes are drawn from the CMS public code set (G0438 annual
   wellness visit, G0104 flexible sigmoidoscopy, 82270 fecal occult blood,
   90658 flu shot, etc.) but attached to synthetic claims, not real ones. */
options obs=100; /* cap input rows for the captured run */

libname extracts "./input";

data extracts.car_hcpcs2013;
	length bene_id $10 claim_id $12 hcpcs_cd $5;
	format expnsdt1 date9.;
	input bene_id $ claim_id $ expnsdt1 date9. hcpcs_cd $;
	year=2013;
	datalines;
S00000001 CARCLM00001 15JAN2013 G0438
S00000001 CARCLM00002 03JUL2013 99213
S00000002 CARCLM00003 22FEB2013 G0104
S00000003 CARCLM00004 10MAR2013 82270
S00000004 CARCLM00005 05APR2013 90658
S00000005 CARCLM00006 19MAY2013 99214
;
run;

data extracts.car_hcpcs2014;
	length bene_id $10 claim_id $12 hcpcs_cd $5;
	format expnsdt1 date9.;
	input bene_id $ claim_id $ expnsdt1 date9. hcpcs_cd $;
	year=2014;
	datalines;
S00000001 CARCLM00007 20JAN2014 G0439
S00000002 CARCLM00008 14FEB2014 G0105
S00000006 CARCLM00009 02JUN2014 G0103
S00000007 CARCLM00010 30AUG2014 99215
;
run;

data extracts.op_hcpcs2013;
	length bene_id $10 claim_id $12 hcpcs_cd $5;
	format thru_dt date9.;
	input bene_id $ claim_id $ thru_dt date9. hcpcs_cd $;
	year=2013;
	datalines;
S00000003 OPCLM00001 11MAR2013 77067
S00000004 OPCLM00002 06APR2013 G0102
S00000008 OPCLM00003 15SEP2013 82947
;
run;

data extracts.op_hcpcs2014;
	length bene_id $10 claim_id $12 hcpcs_cd $5;
	format thru_dt date9.;
	input bene_id $ claim_id $ thru_dt date9. hcpcs_cd $;
	year=2014;
	datalines;
S00000005 OPCLM00004 21JAN2014 G0202
S00000009 OPCLM00005 09NOV2014 G0008
;
run;
