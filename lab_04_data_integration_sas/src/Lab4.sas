/*Importing fertility dataset*/
proc import datafile= '/home/u64344853/myWork/lab4/fertility.csv'
	out= Fertility
	dbms=csv
	replace;
	getnames=yes;
run;

/*Importing Life_Expectancy_Data dataset*/
proc import datafile= '/home/u64344853/myWork/lab4/Life_Expectancy_Data.csv'
	out= Life_expectancy
	dbms=csv
	replace;
	getnames=yes;
run;


/*Getting only data from 2000 from life expectation*/
proc sql;
	create table clean_life_expect as
	select a.Country,  a.'Life expectancy'n as Life_expectancy
	from Life_expectancy as a
	where a.Year = 2000;
quit;

/*getting data from 2000 only from fertility*/
proc sql;
	create table clean_fert as
	select a.'Country Name'n as CountryName, a.'Country Code'n as CountryCode,  a.'2000'n as Fertility_2000
	from Fertility as a;
quit;


/*Cleaning*/
proc sql;
	create table clean_fert as
	select *
	from clean_fert as a
	where Fertility_2000 > 0;
quit;

proc sql;
	create table clean_life_expect as
	select *
	from clean_life_expect as a
	where Life_expectancy > 0;
quit;

/*Inner Join: Keep only matching records*/
proc sql;
	create table data_inner_join as
	select a.CountryName, a.CountryCode, a.Fertility_2000, b.Life_expectancy
	from clean_fert as a
	inner join clean_life_expect as b
	on a.CountryName = b.Country;
quit;

proc print data = data_inner_join (obs=10);
run;



/*Left Join: Keep all records from primary table*/
proc sql;
create table data_left_join as
	select a.CountryName, a.CountryCode, a.Fertility_2000, b.Life_expectancy
	from clean_fert as a
	left join clean_life_expect as b
	on a.CountryName = b.Country;
quit;

proc print data = data_left_join (obs=10);
run;


/*Full Join: Keep all records from both tables*/
proc sql;
create table data_full_join as
	select a.CountryName, a.CountryCode, a.Fertility_2000, b.Life_expectancy
	from clean_fert as a
	inner join clean_life_expect as b
	on a.CountryName = b.Country;
quit;

proc print data = data_full_join (obs=10);
run;

/*Creating the product of the feritility rate with life expectation*/
proc sql;
create table new_metric as
	select a.CountryName, 
		a.CountryCode, 
		a.Fertility_2000,
		a.Life_expectancy,
		a.Fertility_2000 * a.Life_expectancy as product_of_fert_life_expec,
	from data_inner_join as a;
quit;

proc means data=new_metric mean std median q1 q3 min max var p5 p25 p50 p75 p90;
	var Fertility_2000 Life_expectancy product_of_fert_life_expec; /*Getting numeric statistics*/
run;

proc freq data=new_metric; /*Getting categorical statistics*/
run; 

proc sgplot data=new_metric; /*Plotting a Histogram for Life expectancy*/
	histogram Life_expectancy;
	yaxis label= "Frequency";
	xaxis label= "Life expectancy";
	title "Total Life expectancy Frequency";
run;


proc sgplot data=new_metric; /*Plotting a Histogram for Fertility rate*/
	histogram Fertility_2000;
	yaxis label= "Frequency";
	xaxis label= "Fertility Rate";
	title "Total Fertility rate Frequency";
run;

proc sgplot data=new_metric; /*Plotting a Scatter plot*/
	scatter x=Fertility_2000 y=Life_expectancy;
	yaxis label= "Life Expectancy rate";
	xaxis label= "Fertility rate";
	title "Life expectancy rate vs Fertility rate";
run;

proc sgplot data=new_metric; /*Plotting a Scatter plot*/
	scatter x=Fertility_2000 y=product_of_fert_life_expec;
	xaxis label= "Fertility Rate";
	yaxis label= "product of fert and life expec";
	title "Fertility Rate vs product_of_fert_life_expec rate";
run;


proc sgplot data=new_metric; /*Plotting a Scatter plot*/
	scatter x=Life_expectancy y=product_of_fert_life_expec;
	xaxis label= "Life Expectancy rate";
	yaxis label= "product of fert and life expec";
	title "Life expectancy rate vs product_of_fert_life_expec rate";
run;
