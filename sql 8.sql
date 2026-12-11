use datasets;
 select * from tips;
 
 -- 1. find the totalbill for size 2 and round to 2 decimal places
 select Round(sum(total_bill),2) as 'total bill' from tips where size=2;
 
 -- 2. find the totalbill, minimum, maximum and average bills of each size and return it as nearest integer
 select size,round(sum(total_bill)) as 'total bill',
			round(min(total_bill)) as 'minimum bill',
            round(max(total_bill)) as 'maximum bill',
            round(avg(total_bill)) as 'average bill' from tips group by size;
            
 -- 3. return the sizes total record count which is more than 30
 select size,count(size)from tips group by size having count(size)>30;
 
 -- 3.1. return the records count in decending order, which is day wise total count is morethan 25
 select day,count(*) as total_count from tips
 group by day
 having total_count > 25
 order by total_count desc;
 
 -- 4. find the which day more people came for food 
 select day, sum(size) as total_people from tips
 group by daydeptdeptemployees
 order by total_people desc
 limit 1;
 
 -- 5. find the maximum tip given on as per the day
 select day, max(tip) from tips
 group by day;
 
 -- 6. return each size smoker count in decending order as per the count
 select size, count(*) as total_count from tips
 where smoker = 'yes'
 group by size
 order by total_count desc;
 
 -- if() function syntax:
 -- if(condition, true_exp, false_exp)
 -- return records as if smoker as 1 and non-smoker as 0
 select smoker, if(smoker = 'yes', 1, 0), gender, if(gender='male', 1, 0)from tips;
 
 -- return unique values in day field
 select distinct day from tips;
 select day from tips
 group by day;
 
 -- return unique values in time
 select distinct time from tips;
 
 -- case when syntax
    /* CASE WHEN condition THEN exp
            WHEN condition THEN exp
            ELSE explain
		END*/
 
-- 10.
select distinct day, case when day='thur' THEN 4
                WHEN day = 'fri' THEN 5
                WHEN day = 'sat' THEN 6
                WHEN day = 'sun' THEN 7
                END as Day_number from tips;                
-- below 15 - low
-- 15 to 30 - medium
-- above 30 - high

select total_bill from tips;

-- 11.
select total_bill, case when total_bill < 15 THEN 'Low'
                 WHEN  15 < total_bill < 30 THEN 'Medium'
                 ELSE 'High'
                 END as category from tips;
                 
select total_bill,
if(total_bill <= 15, 'LOW',if(15 < total_bill < 30, 'Medium', 'High')) as category from tips;

select size, count(*) from tips
group by size;