select * from "sql-practice".public.t_ontime_reporting

--origins and their respective destinations
select "ORIGIN", "ORIGIN_CITY_NAME", "DEST", "DEST_CITY_NAME" from "sql-practice".public.t_ontime_reporting

--cancelled destinations
select "CANCELLED", "DEST", "DEST_CITY_NAME" from "sql-practice".public.t_ontime_reporting
