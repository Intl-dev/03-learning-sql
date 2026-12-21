## 2026-12-20

I made my first script to learn SQL, but it didn't work for some reason, it was 

select "ORIGIN", "DEST" from "sql-practice".public.t_ontime_reporting

when I realized thanks to the script saying <none> that I hadn't connected it to the Postgres database 

## 2026-12-20

I was trying to use where, but it told me that "the column Los Angeles, CA doesn't exist", so after trying a lot of stuff like pointing out the table before "ORIGIN_CITY_NAME":

SELECT * FROM "sql-practice".public.t_ontime_reporting WHERE "sql-practice".public.t_ontime_reporting."ORIGIN_CITY_NAME" = "Los Angeles, CA"

I thought, columns use "", and I put "Los Angeles, CA", but it is a string so I still need to use quotation marks, so what would happen if I put single quotation marks? I tried it and the script finally worked YAY!

SELECT * FROM "sql-practice".public.t_ontime_reporting WHERE "ORIGIN_CITY_NAME" = 'Los Angeles, CA'