select * from "sql-practice".public.t_ontime_reporting

--flights where the arrival delay time was between 60 and 69
select "ARR_DELAY", "ORIGIN_STATE_NM", "ORIGIN_CITY_NAME", "DEST_STATE_NM", "DEST_CITY_NAME" from "sql-practice".public.t_ontime_reporting where "ARR_DELAY" between 60 and 69

--flights where the distance was between 100 and 150 
select "DISTANCE", "ORIGIN_STATE_NM", "ORIGIN_CITY_NAME", "DEST_STATE_NM", "DEST_CITY_NAME" from "sql-practice".public.t_ontime_reporting where "DISTANCE" between 100 and 150

--flights between january 23th and january 25th
select "FL_DATE", "ORIGIN_STATE_NM", "ORIGIN_CITY_NAME", "DEST_STATE_NM", "DEST_CITY_NAME" from "sql-practice".public.t_ontime_reporting where "FL_DATE" between '1/23/2026' and '1/25/2026' 