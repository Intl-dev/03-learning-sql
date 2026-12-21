select * from "sql-practice".public.t_ontime_reporting

--Flies from Los Angeles, Detroit or Chicago to Houston, Cincinnati or Orlando
select "FL_DATE", "ORIGIN_STATE_NM", "ORIGIN_CITY_NAME", "DEST_STATE_NM", "DEST_CITY_NAME" from "sql-practice".public.t_ontime_reporting 
where "ORIGIN_CITY_NAME" in ('Los Angeles, CA', 'Detroit, IL', 'Chicago, MI') and "DEST_CITY_NAME" in ('Houston, TX', 'Cincinnati, OH', 'Orlando, FL')