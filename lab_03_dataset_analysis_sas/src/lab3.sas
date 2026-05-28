proc import datafile='/home/u64344853/myWork/Coffe_sales.csv'/*Importing data*/
    out=CoffeeData  
    dbms=csv
    replace;
    getnames=yes;         
run;

proc PRINT data=CoffeeData (obs=10); /* showing the first ten rows*/
run;

proc contents data=CoffeeData; /* showing data structure*/
run;

proc means data=CoffeeData mean std median q1 q3 min max var p5 p25 p50 p75 p90;
	var Money; /*Getting numeric statistics*/
run;

proc freq data=CoffeeData; /*Getting categorical statistics*/
run; 

proc sql;
	select Month_name, count(coffee_name) as TotalAmountCoffee
	from CoffeeData
	group by Month_name;
quit;

proc sql;
	select Weekday, count(coffee_name) as TotalAmountCoffee
	from CoffeeData
	group by Weekday;
quit;

proc sgplot data=CoffeeData; /*Plotting a Histogram for numeric*/
	histogram Money;
	yaxis label= "Frequency";
	xaxis label= "Money";
	title "Total Money Frequency";
run;

proc sgplot data=CoffeeData; /*Plotting a Bar chart*/
	vbar coffee_name;
	yaxis label= "Amount";
	xaxis label= "Coffee Name";
	title "Amount of Coffee";
run;

proc sgplot data=CoffeeData; /*Plotting a Scatter plot*/
	scatter x=coffee_name y=Money / jitter;
	yaxis label= "Amount";
	xaxis label= "Coffee Name";
	title "Amount of Coffee";
run;