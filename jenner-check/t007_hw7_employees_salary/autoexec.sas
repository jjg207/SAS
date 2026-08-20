/* cap input rows for the captured run */
options obs=100;

/* original script read hw.employees from a SAS Studio-provided
   library; redirected to a writable relative path inside the
   bundle's run sandbox */
libname hw '.';
