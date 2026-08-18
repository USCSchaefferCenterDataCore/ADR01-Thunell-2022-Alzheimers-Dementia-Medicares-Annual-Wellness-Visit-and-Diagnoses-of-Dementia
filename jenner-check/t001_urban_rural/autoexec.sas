/* autoexec for t001_urban_rural
   Builds the two small synthetic AHRF-shaped input datasets the adapted
   script reads via libname arf "./input" — a 2012 extract (2003 vintage
   Rural-Urban Continuum Code) and a 2015 extract (2013 vintage code).
   All FIPS state/county pairs and codes below are fabricated for this
   bundle; they are not drawn from any real AHRF release. */
options obs=100; /* cap input rows for the captured run */

libname arf "./input";

data arf.ahrf2012;
	length f00011 $2 f00012 $3 f0002003 3;
	input f00011 $ f00012 $ f0002003;
	datalines;
06 001 1
06 037 1
06 073 2
17 031 1
17 097 3
36 061 1
36 103 5
48 201 1
48 301 9
53 033 2
;
run;

data arf.ahrf2015;
	length f00011 $2 f00012 $3 f0002013 3;
	input f00011 $ f00012 $ f0002013;
	datalines;
06 001 1
06 037 1
06 073 3
17 031 1
17 097 4
36 061 1
36 103 6
48 201 1
48 301 9
53 033 2
;
run;
