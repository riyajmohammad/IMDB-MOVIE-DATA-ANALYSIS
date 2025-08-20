select * from movie_ratings;

//find out the amir khan all movies

select * from movie_ratings
where star1='Amir Khan' 
or star2='Amir Khan'
or star3='Amir Khan'
or star4='Amir Khan';

SELECT * FROM movie_ratings
WHERE imdb_rating>8.2 and
upper(star1)='Amir Khan';

select *
from movie_ratings
where upper(star1)='Amir Khan';


//Amir Khan Movies Analysis 
SELECT * FROM MOVIE_RATINGS
WHERE STAR1='Aamir Khan' 
or STAR2='Aamir Khan' 
or STAR3='Aamir Khan'
or STAR4='Aamir Khan';

SELECT SUM(GROSS)
FROM MOVIE_RATINGS
WHERE STAR1='Aamir Khan' 
or STAR2='Aamir Khan' 
or STAR3='Aamir Khan'
or STAR4='Aamir Khan';
  
8) Find out the movies staring by Aamir Khan and imdb raing more than 8.3

SELECT * FROM MOVIE_RATINGS
WHERE imdb_rating>8.3 and
STAR1='Aamir Khan' 
or STAR2='Aamir Khan' 
or STAR3='Aamir Khan'
or STAR4='Aamir Khan';

//display all movie name who does not recieved certificate

select series_title,certificate
from movie_ratings
where certificate is null;

//display all movie name who  recieved certificate
select series_title,certificate
from movie_ratings
where certificate is not null;

//display all movie name who recieved certificate other then a and ua


select series_title,certificate
from movie_ratings
where certificate not in('A','UA');

//Dispaly all genre does not exist crime

select series_title,genre
from movie_ratings
where genre not like '%Crime%';


//min 
select min(imdb_rating) as  values,'min_value' as min_max
from movie_ratings
union
select max(imdb_rating),'max value'
from movie_ratings;


//Use of group by and having

select count(no_of_votes),certificate
from movie_ratings
where certificate is not null
group by certificate;


select count(certificate),certificate
from movie_ratings
group by certificate
having count(certificate)>120;


select sum(no_of_votes),certificate
from movie_ratings
group by certificate;


