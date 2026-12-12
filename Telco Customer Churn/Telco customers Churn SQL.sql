-- 1.	What is the overall churn rate? 
	Select Cast(sum (Churn_Flag) * 100.0 / count (*) as decimal (5,2)) as Churn_Rate 
	from Churn
	--Overall churn is 26.54%. About 1 in 4 customers (1,869 of 7,043) has left.

--2.	What is the churn rate per contract type? 

	Select contract, cast (sum (Churn_Flag) * 100.0 / count (*) as decimal (5,2)) as Churn_Rate 
	from Churn
	Group by contract 
	Order by Churn_Rate desc 
	--Contract type matters most. Month-to-month churn is 42.71% vs 2.83% on two-year contracts. 
	--Customers without a commitment can leave easily. Possible action: offer discounts for moving to annual contracts.

	--3.	How does churn vary by tenure group? 

	Select Tenure_Group, count (*) as No_of_Customers, cast (sum (Churn_Flag) * 100.0 / count (*) as decimal (5,2)) as Churn_Rate 
	from Churn
	Group by Tenure_Group 
	Order by Churn_Rate desc
	--Churn falls with tenure, from about 47% in the first year to about 10% after four years. 
	--The first year is the riskiest. Action: focus retention on new customers

	--4.	Which internet service type has the highest churn? 
	select internetService, count (*) as Number_of_Customers, sum(Churn_Flag) as Churned_Customers,
	cast (sum (Churn_Flag) * 100.0 / count (*) as decimal (5,2)) as Churn_Rate
	from Churn
	Group by InternetService
	Order by Churn_Rate desc 
	--Fiber optic (41.89%) and electronic check (45.29%) have the highest churn.
	--Possible reasons: fiber’s higher price.

--5   Which payment method has the highest churn? 
Select paymentMethod,  count (*) as Number_of_Customers, sum(Churn_Flag) as Churned_Customers,
	cast (sum (Churn_Flag) * 100.0 / count (*) as decimal (5,2)) as Churn_Rate
	from Churn
	Group by PaymentMethod
	Order by Churn_Rate desc 

 --Electronic check needs a manual payment each month, while automatic payments churn at about 15% to 17%. 
	--Action: encourage automatic payment.

--6   What is the average monthly charge of churned vs retained customers? 
select Churn_Flag, cast(Avg(MonthlyCharges) as decimal (5,2)) as Avg_Monthly_Charges, count (*) as Number_of_Customers
from Churn 
group by Churn_Flag
order by Avg_Monthly_Charges desc 

--Churned customers paid more, about 74.44 vs 61.27 per month. Price may be a factor

--7    How much monthly revenue is lost to churned customers? 
select cast(sum(MonthlyCharges) as decimal (12,2)) as Monthly_Revenue_Lost,
count (*) as Number_of_Customers
from Churn 
where Churn_Flag = 1

--monthly revenue lost to churn is 139,130.85, about 30% of total monthly billing.


--8    Do customers with tech support or online security churn less?
select OnlineSecurity, count (*) as Number_of_Customers, sum(Churn_Flag) as Churned_Customers, 
cast (sum (Churn_Flag) * 100.0 / count (*) as decimal (5,2)) as Churn_Rate
from Churn 
Group by OnlineSecurity
order by Churn_Rate desc

select TechSupport, count (*) as Number_of_Customers, sum(Churn_Flag) as Churned_Customers, 
cast (sum (Churn_Flag) * 100.0 / count (*) as decimal (5,2)) as Churn_Rate
from Churn 
Group by TechSupport
order by Churn_Rate desc

--Tech support and online security are linked to lower churn, about 15% with them vs about 42% without. 
--Action: promote these services, especially to new customers.