create database netflix_analysis;
use netflix_analysis;
create table netflix(show_id varchar(20),type varchar(20), title text, director text, cast text, country text, date_Added text, release_year int, rating varchar(10), duration varchar(20), listed_in text, description text );
select * from netflix limit 10;
select type, count(*) from netflix group by type;
select * from dataset limit 10;
select type, count(*) from dataset group by type;
select count(*) from netflix;
select type, count(*) from netflix group by type;
select type, count(*) as total_content from netflix group by type;
select release_year, count(*) as total_released from netflix group by release_year order by release_year desc;
select country, count(*) as total_content from netflix where country is not null group by country order by total_content desc limit 10;
select rating, count(*) as total from netflix group by rating order by total desc;
select title, duration from netflix where type='Movie' order by duration desc limit 5;
select year(date_added) as year_added, count(*) as total from netflix group by year_added order by year_added desc;
select title from netflix where title like '%love%';
select director, count(*) as total_content from netflix where director is not null group by director order by total_content desc limit 5;
select title, release_year from netflix where type = 'Movie' and release_year > 2015;
select type, rating, count(*) as total from netflix group by type, rating order by total desc;
select title, duration from netflix where type = 'Movie' and duration like '%min%' order by duration desc;
select listed_in, count(*) as total from netflix group by listed_in order by total desc limit 10;
select year(date_added) as year_added, count(*) as total from netflix group by year_added order by year_added desc;
select title, duration from netflix where type = 'TV Show' and duration like '%season%';


