select * from "sql-practice".public.t_ontime_reporting

--All the different origin and destiny city names
select count(distinct "ORIGIN_CITY_NAME") as "Origin Cities Ammount", count(distinct "DEST_CITY_NAME") as "Destiny Cities Ammount" from "sql-practice".public.t_ontime_reporting 

--All the distance traversed with all the flights
select sum("DISTANCE") as "Total Distance" from "sql-practice".public.t_ontime_reporting 
