proc contents data=sashelp.iris; 
run;

proc fastclus data=sashelp.iris 
              out=iris_clusters 
              maxclusters=3     
              maxiter=100       
              outseed=seeds;    
    var SepalLength SepalWidth PetalLength PetalWidth; 
run;

proc print data=iris_clusters(obs=10); 
    var SepalLength SepalWidth PetalLength PetalWidth Cluster;
run;

proc means data=iris_clusters n mean std min max;
    class Cluster;
    var SepalLength SepalWidth PetalLength PetalWidth;
run;


proc sgscatter data=iris_clusters;
    matrix SepalLength SepalWidth PetalLength PetalWidth /
           group=Cluster
           diagonal=(histogram);
run;