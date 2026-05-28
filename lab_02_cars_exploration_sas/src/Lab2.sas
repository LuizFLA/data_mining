data data_cars; /* Naming our table*/
	set sashelp.cars; /*Copies all the data from sashelp.cars*/
run;

proc print data = data_cars (obs=10);/*Prints the data_cars dataset*/
run;

proc CONTENTS data=data_cars; /*Return the data_cars columns information*/
run;

proc sort data=data_cars;
	by Make Origin; /*Sorting by Make and Origin*/
run;

data data_cars; /* Naming our table*/
	set sashelp.cars; /*Copies all the data from sashelp.cars*/
	TotalPrice = MSRP + Invoice; /*Creating a new column by adding  MSRP and Invoice*/
run;

proc print data = data_cars;
run;

proc sql; /*Enters SQL environment*/
	select Make, sum(MSRP) /*Selects make and the sum of MSRP columns*/
	from data_cars /*FROM the data_cars table*/
	group by make; /*Grouping by the Make*/
quit; /*Ends the SQL environment*/

proc print data = data_cars (obs=10);
run;

proc means data=data_cars mean min max sum std q1 q3 p25 p50 p75;
	var MSRP Invoice TotalPrice;
run;

proc sgplot data=data_cars;
	histogram TotalPrice;
	yaxis label= "Frequency";
	xaxis label= "Total Price";
	title "Total Price Frequency";
run;
