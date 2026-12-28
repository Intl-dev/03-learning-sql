select * from "sql-practice".public.t_ontime_reporting

--average arrival delay across every origin city and destiny city where arrival delay is higher than 10
select avg("ARR_DELAY") as "AVG_ARRIVAL_DELAY", "ORIGIN_CITY_NAME", "DEST_CITY_NAME" from "sql-practice".public.t_ontime_reporting 
group by "ORIGIN_CITY_NAME", "DEST_CITY_NAME" having avg("ARR_DELAY") > 10

--average arrival delay across every origin city and destiny city in descending order 
select avg("ARR_DELAY") as "AVG_ARRIVAL_DELAY", "ORIGIN_CITY_NAME", "DEST_CITY_NAME" from "sql-practice".public.t_ontime_reporting
group by "ORIGIN_CITY_NAME", "DEST_CITY_NAME" order by avg("ARR_DELAY") desc 

--average arrival delay across every origin city and destiny city in descending order and removing the nulls from average arrival delay (I wanted to combine both exercises)
select avg("ARR_DELAY") as "AVG_ARRIVAL_DELAY", "ORIGIN_CITY_NAME", "DEST_CITY_NAME" from "sql-practice".public.t_ontime_reporting
group by "ORIGIN_CITY_NAME", "DEST_CITY_NAME" having avg("ARR_DELAY") is not null order by avg("ARR_DELAY") desc 