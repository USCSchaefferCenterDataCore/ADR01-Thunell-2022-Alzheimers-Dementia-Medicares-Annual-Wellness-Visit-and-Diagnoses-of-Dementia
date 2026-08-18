/* autoexec for t003_dementia_dx
   Builds small synthetic inpatient diagnosis extracts shaped like
   dx.ip_diag2010 / dx.ip_diag2011 (bene_id, year, thru_dt, admit_diag,
   principal_diag, diag1-diag3, claim_id). bene_id/claim_id/dates below
   are fabricated for this bundle; the ICD-9 diagnosis codes are real
   public CMS Chronic Conditions Warehouse (CCW) dementia-classification
   codes (330.0 Alzheimer's, 331.11/19 frontotemporal, 290.40-43 vascular
   dementia, 331.83 mild cognitive impairment, etc.), not tied to any
   real beneficiary. */
options obs=100; /* cap input rows for the captured run */

libname dx "./input";

data dx.ip_diag2010;
	length bene_id $10 claim_id $12 admit_diag principal_diag diag1-diag3 $5;
	format thru_dt date9.;
	input bene_id $ claim_id $ thru_dt date9. admit_diag $ principal_diag $ diag1 $ diag2 $ diag3 $;
	year=2010;
	datalines;
S00000001 IPCLM00001 12MAR2010 33111 33111 4019  25000 .
S00000002 IPCLM00002 05JUN2010 29040 29040 4280  .     .
S00000003 IPCLM00003 22SEP2010 78900 78900 4019  .     .
S00000004 IPCLM00004 18NOV2010 33183 33183 25000 .     .
;
run;

data dx.ip_diag2011;
	length bene_id $10 claim_id $12 admit_diag principal_diag diag1-diag3 $5;
	format thru_dt date9.;
	input bene_id $ claim_id $ thru_dt date9. admit_diag $ principal_diag $ diag1 $ diag2 $ diag3 $;
	year=2011;
	datalines;
S00000001 IPCLM00005 08FEB2011 3310  3310  33111 4019  .
S00000002 IPCLM00006 14MAY2011 29040 29040 4280  25000 .
S00000005 IPCLM00007 30JUL2011 4019  4019  .     .     .
S00000006 IPCLM00008 09OCT2011 33189 33189 3319  .     .
;
run;
