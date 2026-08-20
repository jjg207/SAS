/* Adapted from HW2-JavierGarcia.sas.
   Original read `home.space` via `set home.space;` from a pre-loaded
   library the author's SAS Studio session provided. Substituted with an
   inline mock `space` dataset matching the columns the script formats
   and prints (name, type, target, status, launch, cost). Everything
   below the initial DATA step -- PROC CONTENTS, the user-defined
   formats, and the formatted PROC PRINT report -- follows the original's
   structure; the VALUE statement's formatted-text labels are quoted
   string literals here (SAS 9.4 requires this -- the original's
   unquoted A=Active/C=Completed/P=Planned is invalid syntax). */

data work.temp_space;
	length name $ 24 type $ 16 target $ 16 status $ 1;
	input name $ type $ target $ status $ launch : date9. cost;
	format launch date9.;
	datalines;
Voyager1 Probe Interstellar A 05SEP1977 865000000
Voyager2 Probe Interstellar A 20AUG1977 865000000
Cassini Orbiter Saturn C 15OCT1997 3900000000
NewHorizons Flyby Pluto C 19JAN2006 780000000
Artemis1 Crewed Moon C 16NOV2022 4100000000
Artemis3 Crewed Moon P 01SEP2026 4400000000
EuropaClipper Orbiter Europa A 14OCT2024 5200000000
MarsSampleReturn Lander Mars P 01JAN2028 7000000000
;
run;

*A) Display the descriptor portion of the dataset 'space';
proc contents data = work.temp_space;
run;


*B) In one step: Create a user-defined format that assigns;
proc format;

	/*i.'Active' to the value 'A'
      ii.'Completed' to the value 'C'
      iii.'Planned' to the value 'P'*/
	value $statusfmt A='Active'
	                 C='Completed'
	                 P='Planned';

	/*i.'Less than 1 Billion' to values <1,000,000,000
      ii.'At least 1 Billion' to values >= 1,000,000,000*/
	value costfmt low-999999999='Less than 1 Billion'
	              1000000000-high='At least 1 Billion';

run;

*Print the results of the user-define format;
proc print data = work.temp_space;
	format status $statusfmt. cost costfmt.;
run;


*C) Create a report using the space data set such that;

*i. Output to a listing report and an html report;
ods listing file = 'spacehw.lst';

/*ii. Do not display page numbers, display the
      date and time, and set the line size to 100*/
options nonumber nodate linesize=100;


proc format;
	/*vii. Apply the user-defined formats
	       (created in part B) to the
	       appropriate variables.*/
	value $statusfmt A='Active'
	                 C='Completed'
	                 P='Planned';
	value costfmt low-999999999='Less than 1 Billion'
	              1000000000-high='At least 1 Billion';
run;

/*ix. Display the total number of observations
      at the bottom of the report.*/
proc print data = work.temp_space label
	N='Total number of observations = ';

	/*iii. Display the variables: Name, Type, Target,
	       Status, Launch, and Cost (in this order).*/
	var name type target status launch cost;

	/*iv. Only display observations
	      where the Status is 'A' or 'P'.*/
	where status='A' or status='P';

	/*v. Assign the following column headers:
	     'Mission Name', 'Mission Type',
	     'Target or Destination', 'Mission Status',
	     'Launch Date', and 'Estimated Cost'.*/
	label name='Mission Name'
	      type='Mission Type'
	      status='Mission Status'
	      target='Target or Destination'
	      launch='Launch Date'
	      cost='Estimated Cost';

	/*vi. Apply a format to the date values such that
	      they display in the form of '18APR24'.*/
	format status $statusfmt. cost costfmt. launch date7.;

/*viii. Create an appropriate title for the report;
        set the color to red, make it bold,
        set the height to 7,
        and align it to the left.*/
title color=red bold height=7 justify=left
	'Space Missions Report';
run;

ods listing close;
