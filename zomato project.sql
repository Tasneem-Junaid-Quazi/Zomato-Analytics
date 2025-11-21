create database Zomato_Sales_Analysis;
----- 1. Build a country Map Table

create table Country_map as
select CountryCode,
Country as Country_name, count(distinct RestaurantID) as Total_restaurants, 
round(avg(Rating),2) as avg_rating from `zomato restaurant data`
group by CountryCode, Country
order by Total_restaurants;
--------- 2 Build a Calendar Table using the Column Datekey
 ---  add all the below Columns in the Calendar Table using the Formulas.

   create table calender_table as 
   select
   Date,
   year(date) as year,
   Month(Date) as MonthNo,
   DateName(Month,Date) as MonthfullName,
   Datepart(quarter,Date) as Quarter ,
   format(Date,'yyyy-mmm') as yearmonth,
   Datepart(weekday,Date) as weekdayno,
   DateName(weekday,Date) as weekdayname,
     
     case
      when month(Date) = 4 then 'fm1'
     when month(Date) = 5 then 'fm2'
     when month(Date) = 6 then 'fm3'
     when month(Date) = 7 then 'fm4'
     when month(Date) = 8 then 'fm5'
     when month(Date) = 9 then 'fm6'
     when month(Date) = 10 then 'fm7'
     when month(Date) = 11 then 'fm8'
     when month(Date) = 12 then 'fm9'
     when month(Date) = 1 then 'fm10'
     when month(Date) = 2 then 'fm11'
     when month(Date) = 3 then 'fm12'
     end as financialmonth,
     case
    when month(Date) in (4,5,6) then 'fq1'
     when month(Date) in (7,8,9) then 'fq2'
     when month(Date) in (10,11,12) then 'fq3'
     when month(Date) in (1,2,3) then 'fq4'
     end as financialquarter
     
     from calender_table;
     
   
   
------ 3.Find the Numbers of Restaurants based on City and Country.

select Country, City, count(*) as number_of_restaurants from `zomato restaurant data`
group by Country,city
order by Country , City;


----- 4. Numbers of Restaurants opening based on Year , Quarter , Month

----- - year wise restaurant opened ------


select year(Date) as year ,count(*) as restaurants_opened from `zomato restaurant data`
group by year(Date)
order by year;

----------------- Month  wise restaurant opened  -----

select month(Date) as month ,count(*) as restaurants_opened from `zomato restaurant data`
group by month(Date)
order by month;

--------------  Quarter wise  wise restaurant opened

select year(Date) as year,quarter(Date) as quarter ,count(*) as restaurants_opened from `zomato restaurant data`
group by year(Date),quarter(Date)
order by year,quarter;

------- 5. Count of Restaurants based on Average Ratings

select  Rating, count(*) as number_of_restaurants from `zomato restaurant data`
group by Rating
order by Rating desc;


--------- 6. Create buckets based on Average Price of reasonable size and find out how many restaurants falls in each buckets

select 
case
    When  Average_Cost_for_two <=500 then '0-500'
 When  Average_Cost_for_two > 500 and 
 Average_Cost_for_two <=1000 then '501-1000'
   When  Average_Cost_for_two >1000 and Average_Cost_for_two <=1500 then '1000-1500'
    When  Average_Cost_for_two >1500 and Average_Cost_for_two <=2000 then '1501-2000'
    else '2000+'
    end as price_bucket, count(*) as number_of_restaurants from `zomato restaurant data`
    group by price_bucket
    order by price_bucket;
    
    --------- 7 Percentage of Restaurants based on "Has_Table_booking"

    select Has_Table_booking, count(*) as restaurant_count,
    round(count(*) /(select count(*) from `zomato restaurant data`)*100,2) as percentage
    from  `zomato restaurant data`
    group by Has_Table_booking;

    ------- 8 Percentage of Restaurants based on "Has_Online_delivery "
    
        select Has_Online_delivery, count(*) as restaurant_count,
    round(count(*) /(select count(*) from `zomato restaurant data`)*100,2) as percentage
    from  `zomato restaurant data`
    group by Has_Online_delivery;

    
    ------ 9. Develop Charts based on Cuisines, City, Ratings

     ------ number of restaurant by cuisines ----
     
   select Cuisines, count(*) as restaurant_count 
   from `zomato restaurant data`
   group by Cuisines
   order by restaurant_count desc;
    
    ---- number of restuarant by city
   
  select City, count(*) as restaurant_count 
   from `zomato restaurant data`
   group by City
   order by restaurant_count desc;
   
   ------ Avarage Rating per city ----
   select 
   City, round(avg(Rating),2) as avg_rating  from  `zomato restaurant data`
    group by City
    order by avg_rating desc ;
   
   
   
   