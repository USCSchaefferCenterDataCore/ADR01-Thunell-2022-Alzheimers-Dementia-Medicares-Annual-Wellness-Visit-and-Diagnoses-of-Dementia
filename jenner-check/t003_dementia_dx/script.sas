/* dementia_dx.sas
   pull all dementia dx's and look at the order of
   change in diagnosis code (AD->other dementia and vice versa)

   Dec 22, 2015
*/

/* jenner-check adaptation of dementia/dementia_dx.sas:
   the original loops five claim types (ip/snf/hha/op/car) over 2002-2014
   from a restricted DUA claim-extract libname and applies a site-local
   $demdx. format. We keep the %getdx macro's classification logic
   (CCW/other dementia dx code matching, first-5-unique-code capture, the
   dxtypes summary string) completely unmodified and call it once, for
   inpatient (ip) claims 2010-2011, against a small synthetic diagnosis
   extract shaped like dx.ip_diag&year, built via libname dx "./input"
   instead of the restricted CVP libname. ICD-9 codes below (3310, 33111,
   29040, etc.) are real public CMS Chronic Conditions Warehouse (CCW)
   dementia-classification codes; bene_id/claim_id/dates are fabricated.
   The $demdx. format used only for display in the original is dropped
   from the two PROC FREQ TABLE statements below since it isn't shipped
   in this repo; the classification logic itself is untouched. */

options ls=150 ps=1000 nocenter replace compress=yes mprint;

%let maxyr=2011;

%let ccw_dx="3310"  "33111" "33119" "3312"  "3317"  "2900"  "29010"
            "29011" "29012" "29013" "29020" "29021" "2903"  "29040"
            "29041" "29042" "29043" "2940"  "29410" "29411" "29420"
            "29421" "2948"  "797";

%let oth_dx="33182" "33183" "33189" "3319" "2908" "2909" "2949";

/* dementia codes by type */
%let AD_dx="3310";
%let ftd_dx="33111", "33119";
%let vasc_dx="29040", "29041", "29042", "29043";
%let presen_dx="29010", "29011", "29012", "29013";
%let senile_dx="3312", "2900",  "29020", "29021", "2903", "797";
%let unspec_dx="29420", "29421";
%let class_else="3317", "2940", "29410", "29411", "2948" ;

/**** other dementia dx codes, not on ccw list ****/
%let lewy_dx="33182";
%let mci_dx="33183";
%let degen="33189", "3319";
%let oth_sen="2908", "2909";
%let oth_clelse="2949";

%let max_demdx=9;

libname dx "./input";
libname proj "./input";

%macro getdx(ctyp,byear,eyear,dxv=,dropv=,keepv=);

   data proj.adrd_dx_&ctyp._&byear._&eyear;

      set
      %do year = &byear %to &eyear;
          dx.&ctyp._diag&year (keep=bene_id year thru_dt diag: &dxv &keepv drop=&dropv)
      %end;
          ; /* end set */

      length demdx1-demdx&max_demdx $ 5 dxtypes $ 13;
      length n_ccwdem n_othdem n_demdx dxsub 3;

      array diag_[*] diag: &dxv ;
      array demdx_[*] demdx1-demdx&max_demdx;

      /* count how many dementia-related dx are found,
         separately by ccw list and other list.
         Keep thru_dt as dx date.
         Keep first 5 dx codes found.
      */
      n_ccwdem=0;
      n_othdem=0;
      dxsub=0;
      do i=1 to dim(diag_);
         if diag_[i] in (&ccw_dx) then n_ccwdem=n_ccwdem+1;
         if diag_[i] in (&oth_dx) then n_othdem=n_othdem+1;
         if diag_[i] in (&ccw_dx &oth_dx) then do;
            found=0;
            do j=1 to dxsub;
               if diag_[i]=demdx_[j] then found=j;
            end;
            if found=0 then do;
               dxsub=dxsub+1;
               if dxsub<=&max_demdx then demdx_[dxsub]=diag_[i];
            end;
         end;
      end;

      if n_ccwdem=0 and n_othdem=0 then delete;  /* just keep dementia diagnoses */
      else demdx_dt=thru_dt;

      n_demdx=sum(n_ccwdem,n_othdem);

      /* summarize the types of dementia dx
         into a string: AFVPSUElmdse
         uppercase are CCW dx codes, lowercase are others */

      do j=1 to dxsub;
         select (demdx_[j]);
            when (&AD_dx)  substr(dxtypes,1,1)="A";
            when (&ftd_dx) substr(dxtypes,2,1)="F";
            when (&vasc_dx) substr(dxtypes,3,1)="V";
            when (&presen_dx) substr(dxtypes,4,1)="P";
            when (&senile_dx) substr(dxtypes,5,1)="S";
            when (&unspec_dx) substr(dxtypes,6,1)="U";
            when (&class_else) substr(dxtypes,7,1)="E";
            when (&lewy_dx) substr(dxtypes,8,1)="l";
            when (&mci_dx) substr(dxtypes,9,1)="m";
            when (&degen) substr(dxtypes,10,1)="d";
            when (&oth_sen) substr(dxtypes,11,1)="s";
            when (&oth_clelse) substr(dxtypes,12,1)="e";
            otherwise substr(dxtypes,13,1)="X";
         end;
      end;

      drop diag: &dxv thru_dt i j;
      rename dxsub=dx_max;

      label n_ccwdem="# of CCW dementia dx"
            n_othdem="# of other dementia dx"
            n_demdx="Total # of dementia dx"
            dxsub="# of unique dementia dx"
            demdx1="Dementia diagnosis 1"
            demdx_dt="Date of dementia diagnosis"
            dxtypes="String summarizing types of dementia dx"
            ;
run;

title2 dementia_dx_&ctyp._&byear._&eyear;
proc freq data=proj.adrd_dx_&ctyp._&byear._&eyear;
   table n_ccwdem n_othdem n_demdx dx_max
         n_demdx*n_ccwdem*n_othdem
         dxtypes
         /missing list;
run;
%mend getdx;

%getdx(ip,2010,&maxyr.,dxv=admit_diag principal_diag,keepv=claim_id)

proc print data=proj.adrd_dx_ip_2010_&maxyr.; run;
