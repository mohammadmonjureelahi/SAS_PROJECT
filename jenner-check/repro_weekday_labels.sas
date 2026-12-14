/* Simulated orders, 84 consecutive days from 2007-06-03 (a Sunday), two per day. */
data orders;
  do d = 0 to 83;
    Order_Date = '03JUN2007'd + d;
    Week_Day = weekday(Order_Date);
    do k = 1 to 2;
      Sales = 100 + 10*Week_Day + k;
      output;
    end;
  end;
  format Order_Date date9.;
  keep Order_Date Week_Day Sales;
run;

/* As written in the project: 1 = MON ... 7 = SUN */
data as_written;
  set orders;
  if Week_Day = 1 then Week_Day_Q = "MON";
  else if Week_Day = 2 then Week_Day_Q = "TUE";
  else if Week_Day = 3 then Week_Day_Q = "WED";
  else if Week_Day = 4 then Week_Day_Q = "THU";
  else if Week_Day = 5 then Week_Day_Q = "FRI";
  else if Week_Day = 6 then Week_Day_Q = "SAT";
  else if Week_Day = 7 then Week_Day_Q = "SUN";
run;

/* WEEKDAY returns 1 = Sunday ... 7 = Saturday */
data fixed;
  set orders;
  if Week_Day = 1 then Week_Day_Q = "SUN";
  else if Week_Day = 2 then Week_Day_Q = "MON";
  else if Week_Day = 3 then Week_Day_Q = "TUE";
  else if Week_Day = 4 then Week_Day_Q = "WED";
  else if Week_Day = 5 then Week_Day_Q = "THU";
  else if Week_Day = 6 then Week_Day_Q = "FRI";
  else if Week_Day = 7 then Week_Day_Q = "SAT";
run;

/* Real weekday name of each date, from the DOWNAME format */
data check_as_written;
  set as_written;
  Real_Day = upcase(put(Order_Date, downame3.));
  Match = (Real_Day = Week_Day_Q);
run;
data check_fixed;
  set fixed;
  Real_Day = upcase(put(Order_Date, downame3.));
  Match = (Real_Day = Week_Day_Q);
run;

title "As written: share of rows whose label is the real weekday";
proc means data=check_as_written n mean maxdec=2;
  var Match;
run;
title "Fixed: share of rows whose label is the real weekday";
proc means data=check_fixed n mean maxdec=2;
  var Match;
run;
title "As written: mean Sales by label";
proc means data=as_written mean maxdec=1;
  class Week_Day_Q;
  var Sales;
run;
title "Fixed: mean Sales by label";
proc means data=fixed mean maxdec=1;
  class Week_Day_Q;
  var Sales;
run;
