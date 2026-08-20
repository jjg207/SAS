/* cap input rows for the captured run */
options obs=100;

/* original script wrote hw.paintings to a SAS Studio home-folder library
   (libname hw '/home/u63837117/homework';); redirected to a writable
   relative path inside the bundle's run sandbox */
libname hw '.';
