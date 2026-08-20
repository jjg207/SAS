/* Adapted from HW7-JavierGarcia.sas.
   Original read hw.employees from a pre-loaded SAS Studio library.
   Substituted with an inline mock employees dataset carrying the same
   columns the script reads (EmployeeID, Years, Salary, Education,
   Branch, MaritalStatus, CommuteDistance, YearsSincePromotion). The
   GCHART/GPLOT graphics exercises (parts b, c, d, e) are dropped --
   they need SAS/GRAPH device output this bundle format can't capture
   meaningfully -- but every DATA-step/PROC PRINT/PROC CONTENTS
   exercise (parts a, f, g, h, i, j: running totals via SUM()/sum
   statement, per-branch accumulation with FIRST./LAST., multi-year
   salary projection, and single-step multi-output splitting by
   MaritalStatus) is unmodified from the original. */

data hw_employees;
	length Branch $ 12 Education $ 10 MaritalStatus $ 10;
	input EmployeeID Years Salary Education $ Branch $ MaritalStatus $ CommuteDistance YearsSincePromotion;
	datalines;
101 3 62000 Bachelor LosAngeles Single 12 1
102 7 81000 Master Boston Married 8 3
103 1 54000 Bachelor Miami Single 20 0
104 10 95000 Master Seattle Divorced 5 5
105 4 67000 Bachelor LosAngeles Married 15 2
106 2 58000 Bachelor Boston Single 10 1
107 8 88000 Master Miami Married 6 4
108 5 71000 Bachelor Seattle Single 18 2
;
run;

data hw.employees;
	set hw_employees;
run;

*** a);
* Create a report that displays the descriptor portion of the data set;
proc contents data=hw.employees;
run;

*** c);
data employees_valid;
	set hw.employees;
	* Modify the code in part B to only display valid values for Years;
	where years >= 0;
run;

*** f);
* Use the employees data set to create two new data sets (e1, e2) each with a running total (SalaryRT) of the Salary;
data e1;
	set hw.employees;
	* i. In the e1 data set, use the sum() function;
	SalaryRT=sum(SalaryRT,Salary);
	retain;
run;
* Create a report using this data set, but only display the variables EmployeeID, Salary, and SalaryRT;
proc print data=e1;
	var employeeid salary salaryrt;
run;

* ii. In the e2 data set, use the sum statement;
data e2;
	set hw.employees;
	SalaryRT+Salary;
run;
* Create a report using this data set, but only display the variables EmployeeID, Salary, and SalaryRT;
proc print data=e2;
	var employeeid salary salaryrt;
run;

*** g);
* Use the employees data set to create a new data set (e3) with one accumulated totalsalary (TotalSalary) for each Branch;
proc sort data=hw.employees out=branch_sort;
	by branch;
run;

data e3;
	set branch_sort;
	by branch;
	if First.Branch then TotalSalary=0;
	TotalSalary+Salary;
	if Last.Branch;
	*  Only keep the variables Branch and TotalSalary;
	keep branch totalsalary;
run;

* Print out the data set;
proc print data=e3;
	* Display the total salaries with dollar signs, commas, and no decimal places;
	format totalsalary dollar15.2;
run;

* h);
* Create a data set, work.salary, which contains the salary projections for the next two years;
data salary;
	set hw.employees;
	* Los Angeles and Boston branches will receive a 5.1% annual salary increase;
	year=1;
	if branch='LosAngeles' | branch='Boston' then do;
		Salary_Proj=salary*1.051;
	end;
	* Miami and Seattle will receive a 4.9% annual salary increase;
	else do;
		Salary_Proj=salary*1.049;
	end;
	output;
	year=2;
	if branch='LosAngeles' | branch='Boston' then do;
		Salary_Proj=Salary_Proj*1.051;
	end;
	else do;
		Salary_Proj=Salary_Proj*1.049;
	end;
	output;
run;
* Create a report using work.salary;
proc print data=salary label;
	var employeeid branch salary year salary_proj;
	label employeeid='Employee ID'
	      branch='Branch'
	      salary='Current Salary'
	      year='Year'
	      salary_proj='Projected Salary';
	format salary dollar10.2 salary_proj dollar10.2;
run;

*** i);
* Using ONE data step, separate the employees data set into three individual data sets,
  each of which only contains observations for the corresponding value of MaritalStatus;
data single (drop=commutedistance maritalstatus yearssincepromotion)
     married
     divorced (keep=employeeid branch years salary);
	set hw.employees;
	if maritalstatus='Single' then output single;
	if maritalstatus='Married' then output married;
	if maritalstatus='Divorced' then output divorced;
run;

*** j);
proc contents data=single;
run;
proc contents data=married;
run;
proc contents data=divorced;
run;
