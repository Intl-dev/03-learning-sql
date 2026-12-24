select * from "sql-practice".public.t_ontime_reporting

--average distance and average air time
select avg("DISTANCE"), avg("AIR_TIME") from "sql-practice".public.t_ontime_reporting

--average distance traveled per origin city
select avg("DISTANCE"), "ORIGIN_CITY_NAME" from "sql-practice".public.t_ontime_reporting group by "ORIGIN_CITY_NAME"