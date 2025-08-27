
Create table gamesales(
   Rank int,
   Name varchar(700),
   Platform varchar(100),
   Release_year varchar(50),
   Genre varchar(100),
   Publisher varchar(250),
   North_America_sales decimal(5,2),
   Europe_sales decimal(5,2),
   Japan_sales decimal(5,2),
   Other_sales decimal(5,2),
   Global_sales decimal(5,2)

);

select * from gamesales;


update gamesales
set release_year = NULL
where release_year = 'N/A';


Select name from gamesales
Where release_year is NULL


select * from gamesales


--- Game from each year with highest global sales

select release_year,
       name,
       platform,
       genre,
       publisher,
       global_sales
from gamesales g
where release_year is not NULL
  and global_sales = (
      select max(global_sales)
      from gamesales
      where release_year = g.release_year
  )
order by release_year ASC;


--- Platform with highest number of game releases

select platform,
       count(*) as total_games
from gamesales
group by platform
order by total_games DESC;


--- Year with Total highest global sales

select release_year,
       sum(global_sales) as total_sales
from gamesales
where release_year is not NULL
group by release_year 
order by total_sales DESC
LIMIT 5;


--- Which game was sold the most in North America, Europe and Japan

-- North America
select name, release_year, platform, global_sales, north_america_sales
from gamesales
where north_america_sales = (select max(north_america_sales) from gamesales);

-- Europe
select name, release_year, platform, global_sales, europe_sales
from gamesales
where europe_sales = (select max(europe_sales) from gamesales);

-- Japan
select name, release_year, platform, global_sales, japan_sales
from gamesales
where japan_sales = (select max(japan_sales) from gamesales);



--- Genre with least number of global sales each year

select release_year,
       genre,
       name AS title,
       global_sales
from gamesales g1
where release_year is not NULL
  and global_sales = (
      select min(global_sales)
      from gamesales
      where release_year = g1.release_year
  )
order by release_year ASC;



--- Top 3 game genre with the highest average global sales

select genre,
       avg(global_sales) as avg_global_sales
from gamesales
where release_year is not NULL
group by genre
order by avg_global_sales DESC
Limit 3;



--- Year with the highest number of game release

select release_year,
       count(*) AS games_released
from gamesales
where release_year is not NULL
group by release_year
order by games_released DESC
Limit 1;


--- Most popular genre in each region

-- North America
select genre,
       sum(north_america_sales) AS total_sales
from gamesales
group by genre
order by total_sales DESC
Limit 1;


-- Europe
select genre,
       sum(europe_sales) AS total_sales
from gamesales
group by genre
order by total_sales DESC
Limit 1;


-- Japan
select genre,
       sum(japan_sales) AS total_sales
from gamesales
group by genre
order by total_sales DESC
Limit 1;




--- Average global sales by each genre in each year

select release_year,
       genre,
       ROUND(avg(global_sales),2) AS avg_sales_per_game
from gamesales
where release_year is not NULL
group by release_year, genre
order by release_year, avg_sales_per_game DESC;



