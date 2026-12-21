select * from "sql-practice".public.t_ontime_reporting

--destinations from Los Angeles
select "ORIGIN", "ORIGIN_CITY_NAME", "DEST", "DEST_CITY_NAME" from "sql-practice".public.t_ontime_reporting where "ORIGIN_CITY_NAME" = 'Los Angeles, CA'

--flights from Los Angeles to Chicago
select "ORIGIN", "ORIGIN_CITY_NAME", "DEST", "DEST_CITY_NAME" from "sql-practice".public.t_ontime_reporting where "ORIGIN_CITY_NAME" = 'Los Angeles, CA' and "DEST_CITY_NAME" = 'Chicago, IL'

--flights from Los Angeles to Chicago or Detroit
select "ORIGIN", "ORIGIN_CITY_NAME", "DEST", "DEST_CITY_NAME" from "sql-practice".public.t_ontime_reporting 
where "ORIGIN_CITY_NAME" = 'Los Angeles, CA' and ("DEST_CITY_NAME" = 'Chicago, IL' or "DEST_CITY_NAME" = 'Detroit, MI')