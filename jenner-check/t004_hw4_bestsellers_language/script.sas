/* Adapted from HW4-JavierGarcia.sas.
   Original built work.bestsellers via PROC IMPORT of a .xlsx file
   uploaded to SAS Studio (Exercise 1a) -- not reproducible without that
   binary file. This bundle picks up at Exercise 2, which is the
   reusable logic: classifying each book's Language from its Original
   language code, then reporting and re-bucketing by SalesLevel and
   Published era. work.bestsellers is seeded here with an inline mock
   dataset carrying the same columns (Book, Author, Original, Year,
   SalesM, Genre) the original script's DATA step reads. The DATA step
   logic (IF/DO language classification, LENGTH fix, SalesLevel/Published
   bucketing) and the PROC SORT + PROC PRINT reporting below are
   unmodified from the original. */

data work.bestsellers;
	length Book $ 40 Author $ 30 Original $ 3 Genre $ 20;
	input Book & $40.  Author & $30.  Original $  Year  SalesM  Genre & $20.;
	datalines;
The Little Prince  Antoine de Saint-Exupery  FRE 1943 200 Fiction
Harry Potter and the Philosophers Stone  J.K. Rowling  ENG 1997 120 Fantasy
Dream of the Red Chamber  Cao Xueqin  CHI 1791 100 Classic
Don Quixote  Miguel de Cervantes  SPA 1605 500 Classic
The Alchemist  Paulo Coelho  POR 1988 65 Fiction
Pippi Longstocking  Astrid Lindgren  SWE 1945 60 Children
And Then There Were None  Agatha Christie  ENG 1939 100 Mystery
The Little Mermaid  Hans Christian Andersen  DAN 1837 20 Fairy Tale
;
run;


/*2. Use the bestsellers data set created in Exercise 1.
     This data set contains information on the bestselling
     books worldwide.*/

/*2a) Create a temporary SAS data set named books that
     reads in the bestsellers data set.*/
data work.books;
	set bestsellers;
	/*Then do the following in books:
	  i. Create a variable named Language
	     that is assigned a value
	     (i.e. French, Chinese, English, etc.)
	     based on the value of the variable
	     Original (FRE, CHI, ENG, etc.):
	     French: FRE
	     Chinese: CHI
	     English: ENG
	     Spanish: SPA
	     Other: all other values*/
	IF index(original,'FRE') THEN DO;
		Language='French';
	END;
	ELSE IF index(original,'CHI') THEN DO;
		Language='Chinese';
	END;
	ELSE IF index(original,'ENG') THEN DO;
		Language='English';
	END;
	ELSE IF index(original,'SPA') THEN DO;
		Language='Spanish';
	END;
	ELSE DO;
		Language='Other';
	END;
	/*ii. The books dataset should only contain
	      the variables Book, Author, Language,
	      Year, SalesM, and Genre.*/
	drop original;
run;

/*2b) Now create a report using the books data set:
     i. Display the first 100 observations*/
proc print data=books (obs=100) label;
	*ii. Create an appropriate title;
	 title 'Best Selling Books';
	/*iii. Display the variables Title, Author, Language,
	       Year, Genre, and SalesM (in this order)*/
	 var book author language year genre salesm;
	/*iv. Display the following column headers:
	      'Original Language' for Language,
	      'Year Published' for Year, and
	      'Approximate Sales in Millions' for SalesM*/
	label language='Original Language'
	      year='Year Published'
	      salesm='Approximate Sales in Millions';
run;

/*2d) Modify the code from part A to fix this problem
     (highlight the updated code in your pdf file).
     Hint: use a format or length statement.
     Rerun your updated code and your code in part B.
     Check the output to see if the problem has been fixed*/
data work.books;
	set bestsellers;
	length Language $7;
	IF index(original,'FRE') THEN DO;
		Language='French';
	END;
	ELSE IF index(original,'CHI') THEN DO;
		Language='Chinese';
	END;
	ELSE IF index(original,'ENG') THEN DO;
		Language='English';
	END;
	ELSE IF index(original,'SPA') THEN DO;
		Language='Spanish';
	END;
	ELSE DO;
		Language='Other';
	END;
	drop original;
run;

proc print data=books (obs=100) label;
	title 'Best Selling Books';
	var book author language year genre salesm;
	label language='Original Language'
	      year='Year Published'
	      salesm='Approximate Sales in Millions';
run;

/*2e) Use the updated books data set from part D.
     i. Create a SAS data set named books2 from
	    the books data set that only reads in the
	    variables Title, Author, Language, Year,
	    and SalesM.*/
data work.books2;
	set books;
	drop genre;
	/*ii. Create a variable named SalesLevel.
	      Assign the SalesLevel values as follows:

	      'Under 25 million' when SalesM < 25
	      '25 to 50 million' when 25 <= SalesM <= 50
	      'More than 50 million' when SalesM > 50

	      *Make sure that the values of SalesLevel
	      are displayed correctly.*/
	length SalesLevel $20;
	IF salesm<25 THEN DO;
		SalesLevel='Under 25 million';
	END;
	ELSE IF salesm>50 THEN DO;
		SalesLevel='More than 50 million';
	END;
	ELSE DO;
		SalesLevel='25 to 50 million';
	END;
	/*iii. Create a variable named Published that
	       categorizes the year the book was published.
	       Assign the Published values as follows:

	       '2000-present' when the Year is between 2000-2024
	       '1950-1999' when the Year is between 1950-1999
	       '1900-1949' when the Year is between 1900-1949
	       '1850-1899' when the Year is between 1850-1899
	       '1800-1849' when the Year is between 1800-1849
	       '1700-1799' when the Year is between 1700-1799*/
	IF year>=2000 & year<=2024 THEN DO;
		Published='2000-present';
	END;
	ELSE IF year>=1950 & year<=1999 THEN DO;
		Published='1950-1999';
	END;
	ELSE IF year>=1900 & year<=1949 THEN DO;
		Published='1900-1949';
	END;
	ELSE IF year>=1850 & year<=1899 THEN DO;
		Published='1850-1899';
	END;
	ELSE IF year>=1800 & year<=1849 THEN DO;
		Published='1800-1849';
	END;
	ELSE IF year>=1700 & year<=1799 THEN DO;
		Published='1700-1799';
	END;
run;

/*2f) Now create a report using the books2 data set:
  ii. Within each Published, display the sorted descending
	  values of SalesLevel. Within each value of SalesLevel,
	  display the values of Language sorted alphabetically.
	  Within each value of Language,
	  display the values of Title sorted alphabetically.*/
proc sort data=books2 out=temp_books2;
	by published descending saleslevel language book;
run;

/*vi.  Suppress the observation numbers column
  vii. Display the number of observations at the
       bottom of each group*/
proc print data=temp_books2
	noobs
	N='Total number of observations = ' label;
	*i. Display an appropriate title;
	title 'Best Selling Books By Period Published';
	/*ii. Group the values by Published and place each
	      value of Published on its separate page*/
	by published;
	pageby published;
	*iii. Set the Published as an identification variable;
	id published;
	*iv. Only display SalesLevel, Language, Title, and Author;
	var SalesLevel Language Book Author;
	*v. Display 'Sales in Millions' as the column header for SalesLevel
	    and 'Original Language' for Language.;
	label saleslevel='Sales in Millions'
	      language='Original Language';
run;
