create database Movies;
use movies;
create table telugu_movies(
id int,
movie_name varchar(30),
rating float,
genera varchar(30)
); 

create table Actors(
Actor_id int,
Actor_name varchar(20),
Gender Enum("Male","Female"),
Age tinyint,
Movie_id int
);

describe telugu_movies;
describe actors;

-- actors table
-- add city column
-- add no of movies column
-- make gender column should allow either 'm' or 'f'
-- 

-- alter
alter table actors
add column  city varchar(10);
alter table actors modify column gender enum("m","f"); 


drop table actors;

-- insert
insert into telugu_movies values(1, 'kgf', 8.0, "Action"),
					 (2, 'Drama', 8.5, "Bahubali");
                     
select * from telugu_movies;

insert into telugu_movies(movie_name, id, genera, rating)
			values('kgf2',3, 'Action', 8.2);
insert into telugu_movies(movie_name, id, rating, genera)
            values('OM', 4, 9, 'Action');
insert into telugu_movies values(5, 'Mysaa', 11.1, "Drama"),(6, "Action", 9.5, "Vvaan");