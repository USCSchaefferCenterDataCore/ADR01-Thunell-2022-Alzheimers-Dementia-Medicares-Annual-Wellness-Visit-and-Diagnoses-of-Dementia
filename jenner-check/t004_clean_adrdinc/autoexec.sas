/* autoexec for t004_clean_adrdinc
   Builds a small synthetic dataset shaped like exp.ADRDinc_scens_0216 --
   the intermediate "which verification scenario applies" file the
   adapted script cleans up into a single incident/verification date per
   beneficiary. bene_id and all dates below are entirely fabricated; the
   scen/type code values are chosen to walk through the dx-only,
   dx+drug, dx+symptom and death-verified branches documented in the
   original script's own comments. */
options obs=100; /* cap input rows for the captured run */

libname exp "./input";

data exp.ADRDinc_scens_0216;
	length bene_id $10 final_dx_scen final_dxrx_scen final_dxsymp_scen final_all_scen $3
	       death_dx_type death_dxrx_type death_dxsymp_type death_all_type $3;
	format death_date scen_dx_dx2dt scen_dxrx_dxdt scen_dxrx_rxdt scen_dxsymp_dxdt scen_dxsymp_sympdt date9.;

	/* Built via assignment rather than DATALINES: several of the scenario-code
	   fields (final_dxsymp_scen=" 23", final_all_scen="1 3", death_all_type=" sr")
	   carry meaningful leading/embedded blanks that list-input DATALINES cannot
	   represent reliably, so each row is one explicit OUTPUT with all fields set. */
	bene_id="S00000001"; dropdx=0; dropdxrx=0; dropdxsymp=0; dropall=0;
	final_dx_scen="2"; final_dxrx_scen="12"; final_dxsymp_scen="1"; final_all_scen="3";
	final_dx_inc=1; final_dxrx_inc=1; final_dxsymp_inc=1; final_all_inc=1;
	final_dx_verifytime=60; final_dxrx_verifytime=60; final_dxsymp_verifytime=60; final_all_verifytime=60;
	death_date=.; scen_dx_dx2dt="15MAR2012"d; scen_dxrx_dxdt="15MAR2012"d; scen_dxrx_rxdt="20MAR2012"d;
	scen_dxsymp_dxdt="15MAR2012"d; scen_dxsymp_sympdt="10MAR2012"d;
	death_dx_type=""; death_dxrx_type=""; death_dxsymp_type=""; death_all_type="";
	output;

	bene_id="S00000002"; dropdx=0; dropdxrx=0; dropdxsymp=0; dropall=0;
	final_dx_scen="1"; final_dxrx_scen="1"; final_dxsymp_scen="3"; final_all_scen="1";
	final_dx_inc=1; final_dxrx_inc=1; final_dxsymp_inc=1; final_all_inc=1;
	final_dx_verifytime=90; final_dxrx_verifytime=90; final_dxsymp_verifytime=90; final_all_verifytime=90;
	death_date=.; scen_dx_dx2dt="01JUN2013"d; scen_dxrx_dxdt="05JUN2013"d; scen_dxrx_rxdt="01JUN2013"d;
	scen_dxsymp_dxdt="01JUN2013"d; scen_dxsymp_sympdt="08JUN2013"d;
	death_dx_type=""; death_dxrx_type=""; death_dxsymp_type=""; death_all_type="";
	output;

	bene_id="S00000003"; dropdx=0; dropdxrx=0; dropdxsymp=0; dropall=0;
	final_dx_scen="4"; final_dxrx_scen="4"; final_dxsymp_scen="4"; final_all_scen="4";
	final_dx_inc=1; final_dxrx_inc=1; final_dxsymp_inc=1; final_all_inc=1;
	final_dx_verifytime=30; final_dxrx_verifytime=30; final_dxsymp_verifytime=30; final_all_verifytime=30;
	death_date="12DEC2014"d; scen_dx_dx2dt=.; scen_dxrx_dxdt=.; scen_dxrx_rxdt=.;
	scen_dxsymp_dxdt=.; scen_dxsymp_sympdt=.;
	death_dx_type="x r"; death_dxrx_type="x r"; death_dxsymp_type="xsr"; death_all_type="xsr";
	output;

	bene_id="S00000004"; dropdx=1; dropdxrx=0; dropdxsymp=0; dropall=0;
	final_dx_scen="."; final_dxrx_scen="2"; final_dxsymp_scen=" 23"; final_all_scen="2";
	final_dx_inc=.; final_dxrx_inc=1; final_dxsymp_inc=1; final_all_inc=1;
	final_dx_verifytime=.; final_dxrx_verifytime=45; final_dxsymp_verifytime=45; final_all_verifytime=45;
	death_date=.; scen_dx_dx2dt="22JUL2011"d; scen_dxrx_dxdt="22JUL2011"d; scen_dxrx_rxdt=.;
	scen_dxsymp_dxdt=.; scen_dxsymp_sympdt="30JUL2011"d;
	death_dx_type=""; death_dxrx_type=""; death_dxsymp_type=""; death_all_type="";
	output;

	bene_id="S00000005"; dropdx=0; dropdxrx=0; dropdxsymp=0; dropall=0;
	final_dx_scen="2"; final_dxrx_scen="4"; final_dxsymp_scen="3"; final_all_scen="1";
	final_dx_inc=1; final_dxrx_inc=1; final_dxsymp_inc=1; final_all_inc=1;
	final_dx_verifytime=75; final_dxrx_verifytime=75; final_dxsymp_verifytime=75; final_all_verifytime=75;
	death_date="09SEP2015"d; scen_dx_dx2dt="09FEB2015"d; scen_dxrx_dxdt=.; scen_dxrx_rxdt=.;
	scen_dxsymp_dxdt=.; scen_dxsymp_sympdt="05SEP2015"d;
	death_dx_type=""; death_dxrx_type="x"; death_dxsymp_type="s"; death_all_type="";
	output;
run;
