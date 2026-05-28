/*Importing datset */
proc import datafile='/home/u64344853/myWork/lab5/messy_dataset.csv'
	out= MessyData
	dbms= csv
	replace;
	getnames=yes;
run;

/*Printing the first 10 rows*/
proc print data=MessyData (obs=10);
run;

/*To visualize the Data type*/
proc contents data=MessyData;
run;

proc freq data=MessyData;
run;

/*To visualize the Missing Data*/
proc means data=MessyData nmiss; 
run;

/*To visualize the Distribution of the Data*/
proc means data=MessyData;
run;

/*See if there is no duplicate values in the dataset*/
PROC SORT data=MessyData dupout=duplicate_rows NODUPKEY out=MessyData_no_duplicates;
	by Salary Department Age Performance_Score Joining_Date;
run;


proc print data=duplicate_rows;
run;

proc print data=MessyData_no_duplicates;
run;

proc print data=MessyData;
run;

/*Removing all the rows where the date is missing*/
data cleaned;
	set MessyData_no_duplicates;
	
	/*Remove all rows that date is missing*/
	if missing(Joining_Date) OR lowcase(Joining_Date) = "not available" then delete;
	
	/*Ensures the salary is a positive number*/
	if Salary < 0 then Salary = abs(Salary);
    
    /*Convert Age to numeric*/
	AgeNum = input(Age, 2.);
	drop Age;
    rename AgeNum = Age;
    
    /*Convert Performance_Score to numeric*/
    Performance_ScoreNum = input(Performance_Score, 2.);
	drop Performance_Score;
    rename Performance_ScoreNum = Performance_Score;
    
    /*Convert Joining_Date to date format (YYYY-MM-DD) */
	Joining_Date_Num = input(Joining_Date, yymmdd10.);
	format Joining_Date_Num yymmdd10.;
    drop Joining_Date;
    rename Joining_Date_Num = Joining_Date;
run;

proc means data=cleaned;
run;

/*Getting the median values*/	
proc means data=cleaned median noprint;
    var Salary Age Performance_Score;
    output out=medians median= median_Salary median_Age  median_Performance__score;
run;


/*Trying to fx the missing values */
data fixedMissingValues;
  if _N_ = 1 then set work.medians;  /* reads the medians once */
  set work.cleaned;                  /* reads all observations */
  
  if missing(Salary) then Salary = Median_Salary;
  if missing(Age)    then Age    = Median_Age;
  if missing(Performance_Score) then Performance_Score = median_Performance__score;
  if missing(Department) then Department = 'Missing';
  
  drop _TYPE_ _FREQ_ median_Salary median_Age  median_Performance__score;
run;


/*Remove duplicates*/
PROC SORT data=fixedmissingvalues NODUPKEY out=cleaned_no_duplicates;
	by Salary Department Age Performance_Score Joining_Date;
run;


/*fix outliers and wrong input*/
proc means data=cleaned_no_duplicates;
run;

/* Histogram and boxplot (SAS SG procedures) */
proc sgplot data=cleaned_no_duplicates;
  histogram Salary;
  density Salary;
  keylegend / location=inside position=topright;
run;

proc sgplot data=cleaned_no_duplicates;
  vbox Salary;
run;

/* Summary + percentiles */
proc univariate data=cleaned_no_duplicates noprint;
  var Salary;
  output out=sal_stats
    n=Count mean=Mean std=Std median=Median min=Min max=Max
    pctlpts=1 5 10 25 50 75 90 95 99 pctlpre=P_;
run;

proc print data=sal_stats; run;

/*Removing outliers*/
data final;
	if _n_=1 then set sal_stats(keep=P_75);
	set cleaned_no_duplicates;
	if Salary > P_75 then delete;
	drop P_75;
run;

proc sgplot data=cleaned_no_duplicates;
  vbox Salary;
run;


proc print data=final (obs=10); 
run;

proc sgplot data=final;
  vbox Salary;
run;

proc sgplot data=final;
  histogram Salary;
  density Salary;
  keylegend / location=inside position=topright;
run;


/*Generate Summary Statistics Of the new table*/
/*Use PROC MEANS and PROC FREQ to verify the cleaned data.*/

proc print data=final;
run;

proc means data=final;
run;

proc freq data=final;
run;

/*Compare with the original data */
proc means data=MessyData;
run;

proc freq data=MessyData;
run;


/*Experiment*/

/*Group by date of joining see the salary */
proc sql;
	select Joining_Date, sum(Salary) as TotalAmountSalary
	from final
	group by Joining_Date;
quit;

/*Group by date of joining see the performance rating*/
proc sql;
	select Joining_Date, sum(Performance_Score) as TotalAmountPerformance_Score
	from final
	group by Joining_Date;
quit;


/*Group by age see the salary*/
proc sql;
	select Age, sum(Salary) as TotalAmountSalary
	from final
	group by Age;
quit;

/*Group by age see the performance rating*/
proc sql;
	select Age, sum(Performance_Score) as TotalAmountPerformance_Score
	from final
	group by Age;
quit;

/*Group by Department see the performance rating*/
proc sql;
	select Department, sum(Performance_Score) as TotalAmountPerformance_Score
	from final
	group by Department;
quit;

/*Group by Department see the Salary*/
proc sql;
	select Department, sum(Salary) as TotalAmountSalary
	from final
	group by Department;
quit;

/*Group by Department see the avg Salary*/
proc sql;
	select Department, avg(Salary) as TotalAmountSalary
	from final
	group by Department;
quit;


/*Relation between performance rating and Salary*/
proc sgplot data=final; /*Plotting a Scatter plot*/
	scatter x=Performance_Score y=Salary;
	xaxis label= "Performance Score";
	yaxis label= "Salary";
	title "Performance Score vs Salary";
run;

/*Relation between Age and Salary*/
proc sgplot data=final; /*Plotting a Scatter plot*/
	scatter x=Age y=Salary;
	xaxis label= "Age";
	yaxis label= "Salary";
	title "Age vs Salary";
run;


/*Relation between performance rating and Age*/
proc sgplot data=final; /*Plotting a Scatter plot*/
	scatter x=Performance_Score y=Age;
	xaxis label= "Performance Score";
	yaxis label= "Age";
	title "Performance Score vs Age";
run;


/*Correlation matrix */
proc corr data=final;
    var Salary Age Performance_Score Joining_Date;
run;


/*Bar charts to see the difference in the departments*/
proc sgplot data=final;
    vbar Department / response=Salary stat=mean datalabel; 
    xaxis label="Department";
    yaxis label="Average Salary";
    title "Average Salary per Department";
run;
