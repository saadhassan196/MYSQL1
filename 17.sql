select distinct(industry)
from layoffs;
select *, row_number () over(partition by ID, Name, CountryCode, District, Population) As Row_num
from city;

CREATE temporary TABLE `temp_1` (
  `ID` int NOT NULL AUTO_INCREMENT,
  `Name` char(35) NOT NULL DEFAULT '',
  `CountryCode` char(3) NOT NULL DEFAULT '',
  `District` char(20) NOT NULL DEFAULT '',
  `Population` int NOT NULL DEFAULT '0',
  `Row_num` int Null default '',
  PRIMARY KEY (`ID`),
  KEY `CountryCode` (`CountryCode`),
  CONSTRAINT `city_ibfk_1` FOREIGN KEY (`CountryCode`) REFERENCES `country` (`Code`)
) ENGINE=InnoDB AUTO_INCREMENT=4080 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

select*
from layoffs_practice;

CREATE TABLE `layoffs_practice1` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULl,
  `Row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

insert layoffs_practice1
select*, row_number()over(
partition by company, location, industry, `date` )
from layoffs_practice;

drop table layoffs_practice1;

select*
from layoffs_practice1;

select*
from layoffs_practice1
where Row_num > 1;

select *
from layoffs_practice1
where company like 'Cazoo%';

delete 
from layoffs_practice1
where Row_num > 1;


select distinct(Industry)
from layoffs_practice1;

Update layoffs_practice1
set industry = 'Crypto'
where industry like 'Crypto%';

select distinct company
from layoffs_practice1
where company is null or company = '';

select distinct company, trim(company)
from layoffs_practice1;

Update layoffs_practice1
set company = trim(company) ;

select distinct company
from layoffs_practice1;

select *
from layoffs_practice1;
#Changing date's format

select `date`, str_to_date(`date`, '%m/%d/%Y')
from layoffs_practice1;

update layoffs_practice1
set `date` = str_to_date(`date`,'%m/%d/%Y' );

alter table layoffs_practice1
modify column `date` date;

select `date`
from layoffs_practice1;

select *
from layoffs_practice1
where total_laid_off = '' or percentage_laid_off = '' ;
#Blank values dont exist

select *
from layoffs_practice1;

select *
from layoffs_practice1
where (total_laid_off is null) and (percentage_laid_off is null );

delete 
from layoffs_practice1
where (total_laid_off is null) and (percentage_laid_off is null );

select *
from layoffs_practice1;


select*
from layoffs_practice1
where industry is null;

select*
from layoffs_practice1
where industry = '';

select*
from layoffs_practice1
where company = '';

select*
from layoffs_practice1
where company is null;
#So basically yes there are blank values for industry. But there aren't any blank values for company


select t1.industry, t2.industry
from layoffs_practice1 t1
Join layoffs_practice1 t2
on t1.company = t2.company
and t1.location = t2.location 
where (t1.industry is null or t1.industry = '') and 
t2.industry is not null; 

	select *
	from layoffs_practice1 t1
	Join layoffs_practice1 t2
	on t1.company = t2.company
	and t1.location = t2.location 
	where (t1.industry is null or t1.industry = '' ) and 
	t2.industry is not null; 

	Update layoffs_practice1 t1
	Join layoffs_practice1 t2
	on t1.company = t2.company and
	 t1.location = t2.location
	set t1.industry = t2.industry
	where (t1.industry is null or t1.industry = '') and t2.industry is not null;

Update layoffs_practice1 t1
Join layoffs_practice1 t2
on t1.company = t2.company and
 t1.location = t2.location
set  t2.industry = t1.industry #WE needed to swap t1 with t2 because here t2 contained indstry
where (t1.industry is null or t1.industry = '') and t2.industry is not null;

select *
from layoffs_practice1 t1
Join layoffs_practice1 t2
on t1.company = t2.company
and t1.location = t2.location 
where (t1.industry is null or t1.industry = '') and 
t2.industry is not null; 


CREATE TABLE `layoffs_practice2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` date DEFAULT NULL,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `Row_num` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

insert layoffs_practice2
select*
from layoffs_practice1;

select*
from layoffs_practice2;

select*
from layoffs_practice2
where industry = '';

update layoffs_practice2
set industry =  null
where industry = '';

select*
from layoffs_practice2
where industry is null;

select t1.industry, t2.industry
from layoffs_practice2 t1
Join layoffs_practice2 t2
on t1.company = t2.company
and t1.location = t2.location 
where (t1.industry is null) and 
t2.industry is not null; 

	select *
	from layoffs_practice2 t1
	Join layoffs_practice2 t2
	on t1.company = t2.company
	and t1.location = t2.location 
	where (t1.industry is null) and 
	t2.industry is not null; 

	Update layoffs_practice2 t1
	Join layoffs_practice2 t2
	on t1.company = t2.company and
	 t1.location = t2.location
	set t1.industry = t2.industry
	where (t1.industry is null) and t2.industry is not null;

select *
from layoffs_practice2
where company like 'Airbnb%';

#So Basically first I made another table to insure my progress doesn't go in vein. Then I first of made blank industry values into Null. Because blank values have a ton of problem It was 
#Messing up with the process. So after that I did a simple self-Join to find if it actually works before updating. It worked as it only showed filled values for industry on the right side.
#then i just updated the table. 

alter table layoffs_practice2
drop column `Row_num`;

select *
from layoffs_practice2;

select *
from layoffs_practice2
where total_laid_off = '';

select *
from layoffs_practice2
where percentage_laid_off = '';

select *
from layoffs_practice2
where  funds_raised_millions = '';


select *
from layoffs_practice2
where (total_laid_off is not null)  and (percentage_laid_off is not null) and (funds_raised_millions is not null);

select*
from layoffs_practice2
where industry is null;

select*
from layoffs_practice2
where location is null;

select*
from layoffs_practice2
where company is null;

select *
from layoffs_practice2
where company like 'Bally%';

select*
from layoffs_practice2;


select country, sum(funds_raised_millions) AS funds
from layoffs_practice2
where country is not null
group by country;

with CTE_1
as (
select company, country, sum(funds_raised_millions) AS funds
from layoffs_practice2
where country is not null and 3 is not null
group by country, company
),
CTE_2 as (
select*, dense_rank() over (partition by Country order by funds desc) AS `rank`
from CTE_1 
where funds is not null)
select*
from CTE_2
 where `rank` <= 6;
 
 select*
 from layoffs_practice2
 where country = 'Argentina';
 
 WIth CTE_1 as (
 select company, sum(funds_raised_millions) AS funds, country, total_laid_off
 from layoffs_practice2
 where  total_laid_off is not null and company is not null 
 group by company, country,  total_laid_off
 ),
 CTE_2 as (
 select*
 from CTE_1 
 where funds is not null
 ),
 CTE_3 as (
 select*, dense_rank () over (partition by country order by funds desc)  AS rankk
 from CTE_2)
 select*
 from CTE_3
 where rankk <=3;
 
 select*, dense_rank() over (partition by Country order by funds_raised_millions desc)
 from layoffs_practice2;
 
 with CTE_1 AS (
 select company, country, total_laid_off, sum(funds_raised_millions) as funds
 from layoffs_practice2
 where  total_laid_off is not null and company is not null 
group by company, country, total_laid_off
 ),
 CTE_2 as ();
 
 
  WIth CTE_1 as (
 select company, sum(funds_raised_millions) AS funds, country, total_laid_off
 from layoffs_practice2
 where  total_laid_off is not null and company is not null 
 group by company, country,  total_laid_off
 ),
 CTE_2 as (
 select*, sum(funds) over (partition by country order by company) AS fundss
 from CTE_1 
 where funds is not null

 ),
 CTE_3 as (
 select*, (funds/total_laid_off) as ratio
 from CTE_2),
 CTE_4 as (
 select*
 from CTE_3
 )
 select*
 from CTE_4;
 
 
 With CTE_1 as (
 select company, sum(funds_raised_millions) SUM_FUNDS, total_laid_off
 from layoffs_practice2
 group by company, total_laid_off
 ),
 CTE_2 as (
 select*, sum(total_laid_off) over (partition by company order by SUM_FUNDS desc )
 from CTE_1
 )
 select*
 from CTE_2
 where company ='Netflix';
 
  With CTE_1 as (
 select company, total_laid_off, funds_raised_millions
 from layoffs_practice2
 ),
 CTE_2 as (
 select *, sum(total_laid_off) over (partition by company order by sum(funds_raised_millions) desc), sum(funds_raised_millions) SUM_FUNDS
 from CTE_1
 group by company, funds_raised_millions, total_laid_off
 )
 select*
 from CTE_2
 where company ='Netflix';
 
 select Min(`date`), max(`date`)
 from layoffs_practice2
 ;
select*
from layoffs_practice2;

 
  With CTE_1 as (
 select company, sum(funds_raised_millions) SUM_FUNDS, total_laid_off,  sum(total_laid_off) over (partition by company )
 from layoffs_practice2
 group by company, total_laid_off
 ),
 CTE_2 as (
 select*
 from CTE_1
 )
 select*
 from CTE_2
 where company ='Netflix';
 
   With CTE_1 as (
 select company, total_laid_off, funds_raised_millions
 from layoffs_practice2
 ),
 CTE_2 as (
 select *, sum(total_laid_off), sum(funds_raised_millions) As SUM_FUNDS
 from CTE_1
 group by company, funds_raised_millions, total_laid_off
 )
 select*
 from CTE_2
 where company ='Netflix';
 #These arent working
 

 select company, sum(total_laid_off) AS Laid_off, sum(funds_raised_millions) AS SUM_FUNDS
 from layoffs_practice2
 where total_laid_off is not null and funds_raised_millions is not null
 group  by company
 order by 3 desc;
 
  select company, year(`date`) AS `YEAR`, sum(total_laid_off) AS Laid_off, sum(funds_raised_millions) AS SUM_FUNDS
 from layoffs_practice2
 where total_laid_off is not null and funds_raised_millions is not null
 group  by company,`YEAR`
 order by 2 asc ,3 desc;
 
 
 with CTE_1 as (
   select company, year(`date`) AS `YEAR`, sum(total_laid_off) AS Laid_off, sum(funds_raised_millions) AS SUM_FUNDS
 from layoffs_practice2
 where total_laid_off is not null and funds_raised_millions is not null
 group  by company,`YEAR`
 order by 4 desc ,3 desc, 2 asc
 )
 select*, (Laid_off/SUM_FUNDS) AS ratio
 from CTE_1
 where `YEAR` = '2021'
 limit 5
 ;
 
  with CTE_1 as (
   select company, year(`date`) AS `YEAR`, sum(total_laid_off) AS Laid_off, sum(funds_raised_millions) AS SUM_FUNDS
 from layoffs_practice2
 where total_laid_off is not null and funds_raised_millions is not null
 group  by company,`YEAR`
 order by 4 desc ,3 desc, 2 asc
 )
 select*, (Laid_off/SUM_FUNDS) AS ratio
 from CTE_1
 limit 5
 ;