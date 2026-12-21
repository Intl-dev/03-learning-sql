select * from "sql-practice".public.t_ontime_reporting

--Flies where the origin and destiny cities start with "S"
select "ORIGIN", "ORIGIN_CITY_NAME", "DEST", "DEST_CITY_NAME" from "sql-practice".public.t_ontime_reporting where "ORIGIN_CITY_NAME" like 'S%' and "DEST_CITY_NAME" like 'S%'

--Flies that were done at 12:00:00"
select "FL_DATE", "ORIGIN_STATE_NM", "ORIGIN_CITY_NAME", "DEST_STATE_NM", "DEST_CITY_NAME"  from "sql-practice".public.t_ontime_reporting where "FL_DATE" like '%12:00:00%'