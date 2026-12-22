select * from "sql-practice".public.t_ontime_reporting

--flights where the arrival delay is null
select "ARR_DELAY", "FL_DATE", "ORIGIN_STATE_NM", "ORIGIN_CITY_NAME", "DEST_STATE_NM", "DEST_CITY_NAME" from "sql-practice".public.t_ontime_reporting 
where "ARR_DELAY" is null

--flights where the arrival delay is not null
select "ARR_DELAY", "FL_DATE", "ORIGIN_STATE_NM", "ORIGIN_CITY_NAME", "DEST_STATE_NM", "DEST_CITY_NAME" from "sql-practice".public.t_ontime_reporting 
where "ARR_DELAY" is not null
