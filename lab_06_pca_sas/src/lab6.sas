/*Getting the data*/
data data_fish;
	set sashelp.Fish;
run;

/*Printing the first 10 rows*/
proc print data=data_fish (obs=10);
run;

/*To visualize the Data type*/
proc contents data=data_fish; 
run;

/*Treat the missing value*/
data data_fish_cleaned;
	set data_fish;
	
	if missing(Weight) or Weight = 0 then delete;
	
run;

PROC SORT data=data_fish_cleaned NODUPKEY out=fish_cleaned_no_duplicates;
	by Species Weight Height Length1 Length2 Length3 Width;
run;

/*To visualize the Missing Data*/
proc freq data=fish_cleaned_no_duplicates;
run;
proc means data=fish_cleaned_no_duplicates nmiss; 
run;


/*To visualize the Distribution of the Data*/
proc means data=data_fish;
run;

proc means data=fish_cleaned_no_duplicates;
run;



/*Standardizing the data*/
proc standard data=fish_cleaned_no_duplicates std=1 mean=0 out=fish_std;
	var Weight Height Length1 Length2 Length3 Width;
run;

/*Calculating PCA*/
proc princomp data=fish_std out=pca_scores plots=all;
    var Weight Height Length1 Length2 Length3 Width;
run;

proc sgscatter data=pca_scores;
	matrix prin1 prin2 prin3 prin4 prin5 prin6 / group=Species;
run;

proc print data=pca_scores;
run;


/*Getting a dataset with only pc1 and pc2*/
data final_fish;
	set pca_scores;
	
	drop prin3 prin4 prin5 prin6 Weight Height Length1 Length2 Length3 Width;
run;


/*Plots*/
proc sgplot data=pca_scores;
    scatter x=prin1 y=prin2 / group=Species markerattrs=(symbol=circlefilled);
    xaxis label="Principal Component 1";
    yaxis label="Principal Component 2";
    title "PCA: PC1 vs PC2 by Species";
run;

proc sgplot data=fish_cleaned_no_duplicates;
    scatter x=Weight y=Length1 / group=Species markerattrs=(symbol=circlefilled);
    xaxis label="Weight";
    yaxis label="Length1";
    title "Original Data: Weight vs Length1";
run;

proc sgscatter data=pca_scores;
    matrix prin1 prin2 prin3 prin4 prin5 prin6 / group=Species;
    title "Scatter Matrix of PCA Components";
run;

proc sgpanel data=fish_cleaned_no_duplicates;
    panelby Species;
    scatter x=Weight y=Length1;
run;

proc sgpanel data=pca_scores;
    panelby Species;
    scatter x=prin1 y=prin2;
run;
