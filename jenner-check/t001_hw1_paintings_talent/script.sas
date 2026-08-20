/* Adapted from HW1-JavierGarcia.sas.
   Original used `libname data1 '/home/u63837117/data1';` pointing to a
   SAS Studio server path that only exists on the author's account.
   Substituted with an inline mock `talent` dataset carrying the same
   columns the original PROC PRINT reads (FirstName, LastName, Address2,
   Height, Rate). The paintings DATA step below is unmodified from the
   original -- it was already self-contained with inline DATALINES. */

data talent;
	length Address2 $ 20;
	input FirstName $ LastName $ Address2 $ Height Rate;
	datalines;
Maria Alvarez CANTON,NJ 65 2600
John Smith DENVER,CO 70 2800
Priya Nair AUSTIN,TX 68 2450
Chen Wu SEATTLE,WA 72 3100
Ola Johansson OSLO,NO 66 1950
Grace Kim PORTLAND,OR 64 2200
Ahmed Hassan CAIRO,EG 71 2999
;
run;

/* 2. Use the talent data set. Create a single report that:
   a) Only displays: FirstName, LastName, Address2, Height, Rate.
   b) Displays column headers: 'First Name', 'Last Name', 'Location',
      'Height (in)', 'Daily Rate'.
   c) Only displays people whose Address2 is not 'CANTON, NJ' and whose
      Rate is less than 2700.
   d) Displays the number of observations at the bottom of the report */
proc print data = talent N = 'Number of Observations = ' label;
	var FirstName LastName Address2 Height Rate;
	where Address2 <> 'CANTON,NJ' & Rate < 2700;
	label	FirstName = 'First Name'
			LastName = 'Last Name'
			Address2 = 'Location'
			Height = 'Height (in)'
			Rate = 'Daily Rate';
run;


/* 3. Create a data set called paintings in the hw library that contains the following
variables: title, first, last, year, price_paid. The data is as follows: */
data hw.paintings;
input title $ first $ last $ year price_paid;
datalines;
SalvatorMundi Leonardo daVinci 1500 450000000
Interchange Willem deKooning 1955 300000000
TheCardPlayers Paul Cezanne 1895 250000000
NafeaFaaIpoipo Paul Gauguin 1892 210000000
Number17A Jackson Pollock 1948 200000000
No6 Mark Rothko 1951 186000000
;
run;


/* Create a report using your newly created data set. Suppress the observation column
and display 'Title of Painting', 'Artist First Name', 'Artist Last Name', 'Year Completed',
and 'Most Recent Price Paid' as the column headers. Display the total of price_paid
at the bottom of the report. What do you notice about many of the values of title? */
PROC print data=hw.paintings noobs label;
		label	title = 'Title of Painting'
				first = 'Artist First Name'
				last = 'Artist Last Name'
				year = 'Year Completed'
				price_paid = 'Most Recent Price Paid';
		sum price_paid;
run;
