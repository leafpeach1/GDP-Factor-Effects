ods graphics on / discretemax= 1600;
data project;
input Year GDP GFCI Trade CO2 FDI Inflation;
datalines;
2004 2.1 21.3 45.2 5.1 1.8 2.3
2005 3.0 21.8 46.0 5.2 2.0 3.1
2006 2.7 22.0 47.1 5.3 2.2 2.9
2007 1.9 21.5 46.8 5.2 1.9 2.5
2008 0.4 20.9 44.0 5.0 1.6 4.2
2009 -2.5 19.8 39.5 4.7 1.2 -0.4
2010 2.6 20.5 43.9 4.9 1.7 1.8
2011 1.8 21.0 45.6 5.0 1.9 3.0
2012 2.3 21.4 44.9 5.0 1.8 2.6
2013 2.1 21.6 45.3 5.1 2.0 1.9
2014 2.5 22.1 46.7 5.2 2.1 2.2
2015 2.9 22.7 47.5 5.1 2.3 1.1
2016 1.7 22.3 46.2 5.0 2.0 1.5
2017 2.4 22.9 48.0 5.2 2.2 2.4
2018 3.0 23.5 49.1 5.3 2.4 2.9
2019 2.6 23.2 48.4 5.1 2.3 2.3
2020 -3.4 20.1 38.6 4.4 1.4 1.2
2021 5.8 24.0 50.2 4.9 2.6 4.5
2022 2.1 23.6 49.5 5.0 2.4 7.8
2023 1.6 23.4 48.9 5.0 2.2 5.9
;
run;

proc print;
run;

/*Find the relationship between gross domestic product (dependent variable)
 and the selected independent economic variables in the table in a multiple regression methodology.*/

proc means data = project;
var GDP Inflation;
run;

proc reg data=project outest=betas;
    model GDP = GFCI Trade CO2 FDI Inflation;
    title "Linear Regression with the GDP being the Dependent Variable and the GFCI being Independent";
run;

proc reg data=project outest=betas;
    model GDP = Inflation;
    title "Linear Regression with the GDP being the Dependent Variable and the GFCI being Independent";
run;

proc reg data=project outest=betas;
    model GDP = GFCI;
    title "Linear Regression with the GDP being the Dependent Variable and the GFCI being Independent";
run;

proc sgplot data = project;
reg x = Inflation y = GDP/ lineattrs=(color=red);
scatter x = Inflation y = GDP;
run;

proc corr data=project plots=matrix
(histogram);
var GDP Inflation;
run;
