CREATE TABLE bank_churn (
    row_number INT,
    customer_id INT,
    surname VARCHAR(100),
    credit_score INT,
    geography VARCHAR(30),
    gender VARCHAR(10),
    age INT,
    tenure INT,
    balance NUMERIC(14,2),
    num_of_products INT,
    has_cr_card INT,
    is_active_member INT,
    estimated_salary NUMERIC(14,2),
    exited INT,
    complain INT,
    satisfaction_score INT,
    card_type VARCHAR(20),
    point_earned INT
);
select count(*) from bank_churn;
select* from bank_churn lImIt 5;
select
geography,
count(*)as customer_count
from bank_churn
group by geography;
select
geography,
round(avg(balance),2) as avg_balance
from bank_churn
group by geography
order by avg_balance desc;
select
count(*)as exIted_customers
from bank_churn
where exIted=1;
select
count(*)as total_customers,
sum(case when exIted=1 then 1 else 0 end)
as exIted_customers,
round(100.0*sum(case when exIted=1 then 1 else 0 end)
/count(*),2)
as exIted_percentage 
from bank_churn;
select
case when age<30 then'under 30'
when age<=50 then '30 to 50'
else 'above 50'
end as age_group,
count(*) as customer_count
from bank_churn
group by
case 
when age<30 then 'under 30'
when age <=50 then '30 to 50'
else 'above 50'
end;
wIth country_stats as(
select
geography,
count(*)
as total_customers,
sum(case when exIted=1 then 1 else 0
end)
as exIted_customers
from bank_churn
group by geography
)
select geography,
total_customers,
exIted_customers,
round(100.0*exIted_customers/
total_customers,2)
as churn_rate
from country_stats
order by churn_rate desc;
