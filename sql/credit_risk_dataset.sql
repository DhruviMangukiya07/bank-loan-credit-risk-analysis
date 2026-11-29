
select top 10 * from credit_risk_encoded

SELECT
	COUNT(*) AS total_rows
FROM credit_risk_encoded;

SELECT 
	COUNT(*) AS total_columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'credit_risk_encoded';

select distinct loan_grade from credit_risk_encoded

select 
	loan_status,
	count(*) as [no. of records]
from credit_risk_encoded
group by loan_status
order by [no. of records] desc

select
	min(loan_amnt) as [minimum loan amount],
	max(loan_amnt) as [maximum loan amount],
	avg(loan_amnt) as [average loan amount]
from credit_risk_encoded

select 
	person_home_ownership,
	avg(person_income) as [avg person income]
from credit_risk_encoded
group by person_home_ownership
order by [avg person income] desc

select 
	count(*) as [loan_records]
from credit_risk_encoded
where loan_amnt > 20000

select 
	loan_intent,
	count(*) as [no. of loans]
from credit_risk_encoded
group by loan_intent
order by [no. of loans] desc

select 
	loan_grade,
	avg(loan_int_rate) as [avg loan interest rate]
from credit_risk_encoded
group by loan_grade 
order by [avg loan interest rate] desc

select * 
from credit_risk_encoded
where person_age > 30

select
	count(*)
from credit_risk_encoded
where loan_status = 1 

select 
	loan_intent,
	avg(loan_amnt) as [avg loan amount]
from credit_risk_encoded
group by loan_intent
order by [avg loan amount] desc

select 
	person_home_ownership,
	count(*) as [no. of loans]
from credit_risk_encoded
group by person_home_ownership
having count(*) > 5000
order by [no. of loans] desc

select
	loan_grade,
	count(*) as [total_loan],
	sum(
		case 
			when loan_status = 1 then 1 else 0 end) as [defaulted_loans],
	sum(
		case
			when loan_status = 1 then 1 else 0 end) * 100.0 / count(*) as [default_rate%]
from credit_risk_encoded
group by loan_grade
order by [default_rate%] desc


select
	loan_intent,
	count(*) as [total_loan],
	sum(
		case 
			when loan_status = 1 then 1 else 0 end) as [defaulted_loans],
	sum(
		case
			when loan_status = 1 then 1 else 0 end) * 100.0 / count(*) as [default_rate%]
from credit_risk_encoded
group by loan_intent
order by [default_rate%] desc


select 
	avg(loan_int_rate) as [avg interest rate of default loan]
from credit_risk_encoded
where loan_status = 1 

select 
	avg(loan_int_rate) as [avg interest rate of non-default loan]
from credit_risk_encoded
where loan_status = 0 

select 
	person_home_ownership,
	count(*) as total_loan,
	sum(
		case when loan_status = 1 then 1 else 0 end) as default_loan,
	sum(
		case when loan_status = 1 then 1 else 0 end) * 100.0 /count(*) as default_rate
from credit_risk_encoded
group by person_home_ownership 

select top 10 *
from credit_risk_encoded
order by loan_percent_income desc


with cte as (
	select 
		loan_grade,
		sum(
			case when loan_status = 1 then 1 else 0 end) * 100.0 /count(*) as default_rate
	from credit_risk_encoded
	group by loan_grade)
select 
	loan_grade,
	default_rate,
	DENSE_RANK() over (order by default_rate desc) [dense rank]
from cte


select top 3 
		loan_intent,
		sum(
			case when loan_status = 1 then 1 else 0 end) * 100.0 / count(*) as default_rate
from credit_risk_encoded
group by loan_intent
order by default_rate desc


SELECT
    loan_grade,
    AVG(loan_int_rate) AS avg_interest_rate,
    (SELECT AVG(loan_int_rate)
     FROM credit_risk_encoded) AS overall_avg_interest_rate,
    AVG(loan_int_rate) -
    (SELECT AVG(loan_int_rate)
     FROM credit_risk_encoded) AS difference
FROM credit_risk_encoded
GROUP BY loan_grade
ORDER BY loan_grade


with cte as(
	select 
		loan_intent,
		sum(
			case when loan_status = 1 then 1 else 0 end) * 100.0 / count(*) as default_rate
	from credit_risk_encoded
	group by loan_intent)
select * from cte 
order by default_rate desc


with cte as(
	select 
		case 
			when loan_amnt < 5000 then 'Low'
			when loan_amnt < 25000 then 'Medium'
			else 'High'
		end as loan_category,
		count(*) as [no. of loans]
	from credit_risk_encoded
	group by case 
			when loan_amnt < 5000 then 'Low'
			when loan_amnt < 25000 then 'Medium'
			else 'High'
		end )
select * 
from cte 
order by [no. of loans] desc


create view status as
select
	loan_grade,
	count(*) as [no. of loans],
	avg(loan_int_rate) as avg_int_rate,
	sum(
		case when loan_status = 1 then 1 else 0 end) as [no. of default loans],
	sum(
		case when loan_status = 1 then 1 else 0 end) * 100.0 /count(*) as [default_rate]
from credit_risk_encoded
group by loan_grade

select * from status 
order by loan_grade


create view loan_intent_risk as 
select 
	loan_intent,
	count(*) as total_loans,
	sum(
		case when loan_status = 1 then 1 else 0 end) as defaulted_loans,
	sum(
		case when loan_status = 1 then 1 else 0 end) * 100.0 / count(*) as default_rate,
	avg(loan_amnt) as avg_loan_amount
from credit_risk_encoded
group by loan_intent

select * from loan_intent_risk
order by total_loans desc


--Which loan grades have a default rate higher than the overall dataset's default rate?
with cte as(
select
	loan_grade,
	sum(
		case when loan_status = 1 then 1 else 0 end) * 100.0 / count(*) as default_rate,
	( select sum(
		case when loan_status = 1 then 1 else 0 end) * 100.0 / count(*) from credit_risk_encoded) as overall_default_rate
from credit_risk_encoded
group by loan_grade)

select * from cte
where default_rate > overall_default_rate
order by default_rate desc





