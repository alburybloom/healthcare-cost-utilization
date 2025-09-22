PROC IMPORT OUT=work.hospital_costs DATAFILE='data/synthetic/hospital_costs.csv' DBMS=CSV REPLACE;
    GETNAMES=YES;
RUN;

PROC MEANS DATA=work.hospital_costs MEAN MEDIAN MIN MAX;
   VAR Total_Cost Length_Of_Stay;
RUN;

PROC REG DATA=work.hospital_costs;
   MODEL Total_Cost = Age Length_Of_Stay;
RUN;