## 2026-12-20

I made my first script to learn SQL, but it didn't work for some reason, it was 

select "ORIGIN", "DEST" from "sql-practice".public.t_ontime_reporting

when I realized thanks to the script saying <none> that I hadn't connected it to the Postgres database 

## 2026-12-20 

I was trying to use where, but it told me that "the column Los Angeles, CA doesn't exist", so after trying a lot of stuff like pointing out the table before "ORIGIN_CITY_NAME":

SELECT * FROM "sql-practice".public.t_ontime_reporting WHERE "sql-practice".public.t_ontime_reporting."ORIGIN_CITY_NAME" = "Los Angeles, CA"

I thought, columns use "", and I put "Los Angeles, CA", but it is a string, so I still need to use quotation marks, so what would happen if I put single quotation marks? I tried it and the script finally worked YAY!

SELECT * FROM "sql-practice".public.t_ontime_reporting WHERE "ORIGIN_CITY_NAME" = 'Los Angeles, CA'

## 2026-12-21

I executed this query 

select "ORIGIN", "ORIGIN_CITY_NAME", "DEST", "DEST_CITY_NAME" from "sql-practice".public.t_ontime_reporting 
where "ORIGIN_CITY_NAME" = 'Los Angeles, CA' and "DEST_CITY_NAME" = 'Chicago, IL' or "DEST_CITY_NAME" = 'Detroit, MI'

but it didn't show only the rows where the origin city was Los Angeles, so I tried removing "or "DEST_CITY_NAME" = 'Detroit, MI'" and it worked well again, so then I looked at the results and the rows that didn't have "Los angeles" did have "Detroit". And I realized it was doing

where "ORIGIN_CITY_NAME" = 'Los Angeles, CA' and "DEST_CITY_NAME" = 'Chicago, IL'   OR    "DEST_CITY_NAME" = 'Detroit, MI'

so I tried putting the destiny cities inside brackets so the queries did give the rows where the rows where the origin is Los Angeles and the destiny was Chicago or Detroit

select "ORIGIN", "ORIGIN_CITY_NAME", "DEST", "DEST_CITY_NAME" from "sql-practice".public.t_ontime_reporting 
where "ORIGIN_CITY_NAME" = 'Los Angeles, CA' and ("DEST_CITY_NAME" = 'Chicago, IL' or "DEST_CITY_NAME" = 'Detroit, MI') git 

## 2026-12-28

I was executing this query 

select avg("ARR_DELAY"), "ORIGIN_CITY_NAME", "DEST_CITY_NAME" from "sql-practice".public.t_ontime_reporting 
group by "ORIGIN_CITY_NAME", "DEST_CITY_NAME" having avg("ARR_DELAY") > 10

and it did work, but I wanted it to show in descending order, so I tried putting desc in having avg arr delay

select avg("ARR_DELAY"), "ORIGIN_CITY_NAME", "DEST_CITY_NAME" from "sql-practice".public.t_ontime_reporting 
group by "ORIGIN_CITY_NAME", "DEST_CITY_NAME" having avg("ARR_DELAY") > 10 desc

but it popped up an error, so I tried putting it in other places, but it still didn't work and I realized that there was something called order by while watching a guide, and it finally worked. I was planning to only use having for this exercise, but I'll add order by to it

select avg("ARR_DELAY"), "ORIGIN_CITY_NAME", "DEST_CITY_NAME" from "sql-practice".public.t_ontime_reporting 
group by "ORIGIN_CITY_NAME", "DEST_CITY_NAME" having avg("ARR_DELAY") > 10 order by avg("ARR_DELAY") desc