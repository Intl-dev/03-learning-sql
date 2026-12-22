select * from "sql-practice".public.t_ontime_reporting

--values of cancelled flights
select "CANCELLED"  from "sql-practice".public.t_ontime_reporting group by "CANCELLED"

--origin cities that had a cancelled flight at some point
select "CANCELLED", "ORIGIN_CITY_NAME"  from "sql-practice".public.t_ontime_reporting where "CANCELLED" = 1  group by "CANCELLED", "ORIGIN_CITY_NAME" 