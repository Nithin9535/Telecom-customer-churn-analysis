Create database churndb;

use churndb;

select * from
tele
limit 10;

select count(*) 
from tele;

select count(DISTINCT customerid) as unique_customer
from tele;

select count(customerid) - count(distinct customerid) as diplicate
from tele;

select customerid, count(*) as occurence
from tele
group by customerid
having count(*)>1; 

select 
count(*) - count(customerid) as customer_id_null,
count(*) - count(gender) as gender_null,
count(*) - count(seniorcitizen) as senior_null,  
count(*) - count(partner) as partner_null,
count(*) - count(dependents) as depedents_null,
count(*) - count(tenure) as tenure_null,
count(*) - count(phoneservice) as phone_service_null,
count(*) - count(multiplelines) as multiple_null,
count(*) - count(internetservice) as internet_null,
count(*) - count(onlinesecurity) as onlinesecurity_null,
count(*) - count(onlinebackup) as online_null,
count(*) - count(deviceprotection) as protection_null,
count(*) - count(techsupport) as tech_null,
count(*) - count(streamingtv) as tv_null,
count(*) - count(streamingmovies) as movies_null,
count(*) - count(contract) as contract_null,
count(*) - count(paperlessbilling) as billing0_null,
count(*) - count(customerid) as customer_id_null,
count(*) - count(paymentmethod) as payment_null,
count(*) - count(monthlycharges) as mnthly_null,
count(*) - count(totalcharges) as totalcharges_null
from tele;

select count(*) as blank
from tele
where trim(totalcharges) = '';

select customerid,tenure,monthlycharges,totalcharges,churn
from tele 
where trim(totalcharges) = '';

select tenure, count(*) as customer
from tele
where trim(totalcharges) = ''
group by tenure;

select count(*) as zero
from tele
where tenure = 0;

select count(*) as zero
from tele
where totalcharges = '0';

desc tele;

select customerid, totalcharges
from tele
where trim(totalcharges)
not REGEXP '^[0-9]+([.][0-9]+)?$';

alter table tele
modify column totalcharges decimal(10,2);

alter table tele
modify column monthlycharges
decimal(10,2);

alter table tele 
modify column tenure int;

desc tele;

select
min(tenure) as min,
max(tenure) as max,
round(avg(tenure), 2) as avg_
from tele;

select
min(monthlycharges) as min,
max(monthlycharges) as max,
round(avg(monthlycharges), 2) as avg_
from tele;

select
min(totalcharges) as min,
max(totalcharges) as max,
round(avg(totalcharges), 2) as avg_
from tele;

select *
from tele
where tenure < 0
or tenure > 72
or monthlycharges <0
or totalcharges < 0;

select customerid , monthlycharges
from tele
where monthlycharges >
(
 select avg(monthlycharges)
 + 3 *
 STDDEV_POP(monthlycharges)
 from tele
 )
 or monthlycharges<
 (
 select avg(monthlycharges)
 - 3 *
 STDDEV_POP(monthlycharges)
 from tele
 );
 
 select gender, count(*) as customers
 from tele
 group by gender;
 
 select seniorcitizen, count(*) as customer
 from tele
 group by seniorcitizen;
 
 select contract, count(*) as customers
 from tele
 group by contract;

select internetservice, count(*) as customers
from tele
group by internetservice;

select paymentmethod, count(*) as customers
from tele 
group by paymentmethod;

select churn, count(*) as customers
from tele
group by churn;

SELECT
    COUNT(DISTINCT gender) AS gender,
    COUNT(DISTINCT SeniorCitizen) AS senior,
    COUNT(DISTINCT Partner) AS partner,
    COUNT(DISTINCT Dependents) AS dependents,
    COUNT(DISTINCT PhoneService) AS phone,
    COUNT(DISTINCT MultipleLines) AS multiple_lines,
    COUNT(DISTINCT InternetService) AS internet,
    COUNT(DISTINCT OnlineSecurity) AS security,
    COUNT(DISTINCT OnlineBackup) AS backup,
    COUNT(DISTINCT DeviceProtection) AS protection,
    COUNT(DISTINCT TechSupport) AS tech_support,
    COUNT(DISTINCT StreamingTV) AS tv,
    COUNT(DISTINCT StreamingMovies) AS movies,
    COUNT(DISTINCT Contract) AS contract,
    COUNT(DISTINCT PaperlessBilling) AS billing,
    COUNT(DISTINCT PaymentMethod) AS payment,
    COUNT(DISTINCT Churn) AS churn
FROM tele;

SELECT customerID, gender, SeniorCitizen, Churn
FROM tele
WHERE gender NOT IN ('Male', 'Female')
   OR SeniorCitizen NOT IN (0, 1)
   OR Churn NOT IN ('Yes', 'No');

SELECT customerID, PhoneService, MultipleLines
FROM tele
WHERE PhoneService = 'No'
AND MultipleLines <> 'No phone service';

SELECT customerID, InternetService
FROM tele
WHERE InternetService = 'No'
AND (
    OnlineSecurity <> 'No internet service'
    OR OnlineBackup <> 'No internet service'
    OR DeviceProtection <> 'No internet service'
    OR TechSupport <> 'No internet service'
    OR StreamingTV <> 'No internet service'
    OR StreamingMovies <> 'No internet service'
);

SELECT customerID, tenure, TotalCharges
FROM tele
WHERE tenure = 0
AND TotalCharges <> 0;

SELECT customerID, tenure, TotalCharges
FROM tele
WHERE tenure > 0
AND TotalCharges = 0;

SELECT COUNT(*) AS invalid_customer_ids
FROM tele
WHERE customerID IS NULL
OR TRIM(customerID) = '';

SELECT customerID
FROM tele
WHERE customerID NOT REGEXP
'^[0-9]{4}-[A-Z]{5}$';

SELECT
    COUNT(*) AS total_customers,
    COUNT(customerID) AS valid_ids,
    COUNT(DISTINCT customerID) AS unique_ids
FROM tele;

SHOW INDEX FROM tele
WHERE Key_name = 'PRIMARY';

ALTER TABLE tele
MODIFY COLUMN customerID VARCHAR(20) NOT NULL;

alter table tele
add primary key (customerid);

desc tele;

ALTER TABLE tele
ADD COLUMN churn_flag TINYINT;

set sql_safe_updates = 0;
UPDATE tele
SET churnflag =
    CASE
        WHEN Churn = 'Yes' THEN 1
        WHEN Churn = 'No' THEN 0
        ELSE NULL
    END;
    
    set sql_safe_updates =1;
    
    SELECT Churn, churn_flag, COUNT(*) AS customers
FROM tele
GROUP BY Churn, churn_flag;

SELECT
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(AVG(churn_flag) * 100, 2) AS churn_rate
FROM tele;

alter table tele
add column tenure_group varchar(30);
show columns from tele like
'tenure_group';

select tenure_group ,count(*) as cust
from tele
group by tenure_group;

SET SQL_SAFE_UPDATES = 0;

UPDATE tele
SET tenure_group =
    CASE
        WHEN tenure BETWEEN 0 AND 12
            THEN 'New Customers'
        WHEN tenure BETWEEN 13 AND 24
            THEN 'Early Customers'
        WHEN tenure BETWEEN 25 AND 48
            THEN 'Established Customers'
        WHEN tenure BETWEEN 49 AND 72
            THEN 'Loyal Customers'
        ELSE 'Unknown'
    END;

SET SQL_SAFE_UPDATES = 1;

SELECT
    tenure_group,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(AVG(churn_flag) * 100, 2) AS churn_rate
FROM tele
GROUP BY tenure_group
ORDER BY churn_rate DESC;

desc tele;

alter table tele
add column monthly_charge_group
varchar(20);

set sql_safe_updates = 0;

UPDATE tele
SET monthly_charge_group =
    CASE
        WHEN MonthlyCharges < 35 THEN 'Low'
        WHEN MonthlyCharges < 65 THEN 'Medium'
        WHEN MonthlyCharges < 110 THEN 'High'
        WHEN MonthlyCharges >= 110 THEN 'Premium'
        ELSE 'Unknown'
    END;
    
alter table tele
add column service_count int;

UPDATE tele
SET service_count =
    (CASE WHEN PhoneService = 'Yes' THEN 1 ELSE 0 END)
    +
    (CASE WHEN InternetService IN ('DSL', 'Fiber optic')
          THEN 1 ELSE 0 END)
    +
    (CASE WHEN OnlineSecurity = 'Yes' THEN 1 ELSE 0 END)
    +
    (CASE WHEN OnlineBackup = 'Yes' THEN 1 ELSE 0 END)
    +
    (CASE WHEN DeviceProtection = 'Yes' THEN 1 ELSE 0 END)
    +
    (CASE WHEN TechSupport = 'Yes' THEN 1 ELSE 0 END)
    +
    (CASE WHEN StreamingTV = 'Yes' THEN 1 ELSE 0 END)
    +
    (CASE WHEN StreamingMovies = 'Yes' THEN 1 ELSE 0 END);
    
    alter table tele 
    add column contract_group varchar(30);
    
    UPDATE tele
SET contract_group =
    CASE
        WHEN Contract = 'Month-to-month'
            THEN 'Short Term'
        WHEN Contract = 'One year'
            THEN 'Medium Term'
        WHEN Contract = 'Two year'
            THEN 'Long Term'
        ELSE 'Unknown'
    END;
    
alter table tele 
add column senior_status varchar(20);

UPDATE tele
SET senior_status =
    CASE
        WHEN SeniorCitizen = 1 THEN 'Senior Citizen'
        WHEN SeniorCitizen = 0 THEN 'Non-Senior'
        ELSE 'Unknown'
    END;
    
    SELECT senior_status, COUNT(*) AS customers
FROM tele
GROUP BY senior_status;

SELECT customerID,
       churn_flag,
       tenure_group,
       monthly_charge_group,
       service_count,
       contract_group,
       senior_status
FROM tele
LIMIT 10;

select count(*) as total
from tele;

SELECT
    SUM(churn_flag) AS churned_customers,
    COUNT(*) - SUM(churn_flag) AS retained_customers
FROM tele;

SELECT
    ROUND(AVG(churn_flag) * 100, 2) AS churn_rate,
    ROUND((1 - AVG(churn_flag)) * 100, 2)
        AS retention_rate
FROM tele

SELECT
    ROUND(AVG(MonthlyCharges), 2)
        AS avg_monthly_charges
FROM tele;

SELECT
    ROUND(AVG(tenure), 2) AS avg_tenure
FROM tele;

SELECT
    ROUND(SUM(TotalCharges), 2)
        AS total_historical_revenue
FROM tele;

SELECT
    Churn,
    ROUND(SUM(MonthlyCharges), 2)
        AS monthly_charges
FROM tele
GROUP BY Churn;

SELECT
    ROUND(
        SUM(MonthlyCharges * churn_flag), 2
    ) AS revenue_exposure,

    ROUND(
        SUM(MonthlyCharges * churn_flag)
        / SUM(MonthlyCharges) * 100, 2
    ) AS exposure_percentage
FROM tele;

SELECT
    tenure_group,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    COUNT(*) - SUM(churn_flag) AS retained_customers,
    ROUND(AVG(churn_flag) * 100, 2) AS churn_rate
FROM tele
GROUP BY tenure_group
ORDER BY churn_rate DESC;

SELECT
    monthly_charge_group,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(AVG(MonthlyCharges), 2) AS avg_charges,
    ROUND(AVG(churn_flag) * 100, 2) AS churn_rate
FROM tele
GROUP BY monthly_charge_group
ORDER BY churn_rate DESC;

SELECT
    service_count,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(AVG(churn_flag) * 100, 2) AS churn_rate
FROM tele
GROUP BY service_count
ORDER BY service_count;

SELECT
    tenure_group,
    contract_group,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(AVG(churn_flag) * 100, 2) AS churn_rate
FROM tele
GROUP BY tenure_group, contract_group
HAVING COUNT(*) >= 30
ORDER BY churn_rate DESC;

WITH segment_analysis AS
(
    SELECT
        tenure_group,
        contract_group,
        COUNT(*) AS total_customers,
        SUM(churn_flag) AS churned_customers,
        ROUND(AVG(churn_flag) * 100, 2) AS churn_rate
    FROM tele
    GROUP BY tenure_group, contract_group
    HAVING COUNT(*) >= 30
)
SELECT *,
    DENSE_RANK() OVER (
        ORDER BY churn_rate DESC
    ) AS risk_rank
FROM segment_analysis
ORDER BY risk_rank;
    
SELECT
    Contract,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(AVG(churn_flag) * 100, 2) AS churn_rate
FROM tele
GROUP BY Contract
ORDER BY churn_rate DESC;

SELECT
    PaymentMethod,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(AVG(churn_flag) * 100, 2) AS churn_rate
FROM tele
GROUP BY PaymentMethod
ORDER BY churn_rate DESC;
    
    
SELECT
    InternetService,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(AVG(MonthlyCharges), 2) AS avg_charges,
    ROUND(AVG(churn_flag) * 100, 2) AS churn_rate
FROM tele
GROUP BY InternetService
ORDER BY churn_rate DESC;

SELECT Churn, churn_flag, COUNT(*) AS customers
FROM tele
GROUP BY Churn, churn_flag;

SET SQL_SAFE_UPDATES = 0;

UPDATE tele
SET churn_flag =
    CASE
        WHEN LOWER(TRIM(Churn)) = 'yes' THEN 1
        WHEN LOWER(TRIM(Churn)) = 'no' THEN 0
        ELSE NULL
    END;
    
    SET SQL_SAFE_UPDATES = 1;
    
    SELECT Churn, churn_flag, COUNT(*) AS customers
FROM tele
GROUP BY Churn, churn_flag;

SELECT
    InternetService,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(AVG(MonthlyCharges), 2) AS avg_charges,
    ROUND(AVG(churn_flag) * 100, 2) AS churn_rate
FROM tele
GROUP BY InternetService
ORDER BY churn_rate DESC;

SELECT
    TechSupport,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(AVG(churn_flag) * 100, 2) AS churn_rate
FROM tele
WHERE InternetService <> 'No'
GROUP BY TechSupport
ORDER BY churn_rate DESC;

SELECT
    OnlineSecurity,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(AVG(churn_flag) * 100, 2) AS churn_rate
FROM tele
WHERE InternetService <> 'No'
GROUP BY OnlineSecurity
ORDER BY churn_rate DESC;

SELECT churn_flag, COUNT(*) AS customers
FROM tele
GROUP BY churn_flag;

SELECT
    Churn,
    COUNT(*) AS total_customers,
    ROUND(SUM(TotalCharges), 2) AS historical_revenue,
    ROUND(AVG(TotalCharges), 2) AS avg_customer_revenue
FROM tele
GROUP BY Churn;

SELECT
    Contract,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(SUM(MonthlyCharges), 2) AS monthly_revenue,
    ROUND(SUM(MonthlyCharges * churn_flag), 2)
        AS revenue_exposure
FROM tele
GROUP BY Contract
ORDER BY revenue_exposure DESC;

SELECT
    customerID,
    tenure,
    Contract,
    MonthlyCharges,
    TotalCharges
FROM tele
WHERE churn_flag = 1
ORDER BY TotalCharges DESC
LIMIT 10;

ALTER TABLE tele
ADD COLUMN risk_score INT;

SET SQL_SAFE_UPDATES = 0;

UPDATE tele
SET risk_score =
    (CASE WHEN Contract = 'Month-to-month'
          THEN 30 ELSE 0 END)
    +
    (CASE WHEN tenure <= 12
          THEN 25 ELSE 0 END)
    +
    (CASE WHEN PaymentMethod = 'Electronic check'
          THEN 20 ELSE 0 END)
    +
    (CASE WHEN InternetService = 'Fiber optic'
          THEN 15 ELSE 0 END)
    +
    (CASE WHEN TechSupport = 'No'
          THEN 10 ELSE 0 END);

SET SQL_SAFE_UPDATES = 1;

ALTER TABLE tele
ADD COLUMN risk_category VARCHAR(20);

SET SQL_SAFE_UPDATES = 0;

UPDATE tele
SET risk_category =
    CASE
        WHEN risk_score >= 70 THEN 'High Risk'
        WHEN risk_score >= 40 THEN 'Medium Risk'
        ELSE 'Low Risk'
    END;

SET SQL_SAFE_UPDATES = 1;

SELECT
    risk_category,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(AVG(churn_flag) * 100, 2) AS churn_rate
FROM tele
GROUP BY risk_category
ORDER BY churn_rate DESC;

SELECT
    customerID,
    tenure,
    Contract,
    MonthlyCharges,
    risk_score,
    risk_category
FROM tele
WHERE churn_flag = 0
AND risk_category = 'High Risk'
ORDER BY risk_score DESC, MonthlyCharges DESC
LIMIT 20;

SELECT
    COUNT(*) AS high_risk_customers,
    ROUND(SUM(MonthlyCharges), 2)
        AS monthly_revenue_at_risk
FROM tele
WHERE churn_flag = 0
AND risk_category = 'High Risk';

create user 'powerbi_user'@'localhost'
identified by 'Nithin@123';

select user , host , plugin
from mysql.user
where user = 'powebi_user';

alter user 'powerbi_user'@'localhost'
identified by 'Nithin123';

show grants for
'powerbi_user'@'localhost';


select user , host , plugin
from mysql.user
where user = 'powerbi_user';

show grants for
'powerbi_user'@'localhost';

select version(), @@port;

grant select on churndb.*
to 'powerbi_user'@'localhost';

show grants for
'powerbi_user'@'localhost';

SELECT
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    COUNT(*) - SUM(churn_flag) AS retained_customers,
    ROUND(AVG(churn_flag) * 100, 2) AS churn_rate
FROM tele;