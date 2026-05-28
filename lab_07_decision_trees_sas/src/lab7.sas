data heart;
    set sashelp.heart;

    if missing(DeathCause) then delete;
run;

proc print data=heart;


ods graphics on;

proc hpsplit data=heart;
    class Sex Chol_Status BP_Status Weight_Status Smoking_Status DeathCause;

    model Sex = DeathCause BP_Status Weight_Status Smoking_Status AgeAtStart Height Weight Chol_Status Systolic Diastolic;
    
    grow gini;
    prune costcomplexity;

run;
