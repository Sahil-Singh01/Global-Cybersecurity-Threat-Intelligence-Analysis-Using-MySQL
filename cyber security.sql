create database Cyber_Security;
use Cyber_Security;
select * from aa;
ALTER TABLE aa
ADD COLUMN Incident_ID INT AUTO_INCREMENT PRIMARY KEY;

# Business Question

-- Which countries experience the highest number of cyberattacks?

SELECT Country,
       COUNT(*) AS Total_Attacks
FROM cyber_attacks
GROUP BY Country
ORDER BY Total_Attacks DESC;

-- SECTION 1: Dataset Exploration
# Q1. How many incidents are recorded?
SELECT COUNT(*) AS Total_Incidents
FROM cyber_attacks;

# Q2. How many countries are represented?
SELECT COUNT(DISTINCT Country) AS Total_Countries
FROM cyber_attacks;

# Q3. How many industries were targeted?
SELECT COUNT(DISTINCT `Target _Industry`) AS Industries
FROM cyber_attacks;

# Q4. Which years are covered in the dataset?
SELECT DISTINCT Year
FROM cyber_attacks
ORDER BY Year;

-- SECTION 2: Country Analysis
# Q5. Which countries experience the most attacks?
SELECT Country,
       COUNT(*) AS Total_Attacks
FROM cyber_attacks
GROUP BY Country
ORDER BY Total_Attacks DESC;

# Q6. Which countries suffer the highest financial losses?
SELECT Country,
       SUM(Financial_Loss) AS Total_Loss
FROM cyber_attacks
GROUP BY Country
ORDER BY Total_Loss DESC;

# Q7. Which country has the highest average loss per incident?
SELECT Country,
       AVG(Financial_Loss) AS Avg_Loss
FROM cyber_attacks
GROUP BY Country
ORDER BY Avg_Loss DESC;

# Q8. Which countries have the most affected users?
SELECT Country,
       SUM(Number_of_Affected_Users) AS Users_Affected
FROM cyber_attacks
GROUP BY Country
ORDER BY Users_Affected DESC;

-- SECTION 3: Attack Type Analysis
# Q9. What are the most common attack types?
SELECT Attack_Type,
       COUNT(*) AS Total
FROM cyber_attacks
GROUP BY Attack_Type
ORDER BY Total DESC;

# Q10. Which attack type causes the highest losses?
SELECT Attack_Type,
       SUM(Financial_Loss) AS Loss
FROM cyber_attacks
GROUP BY Attack_Type
ORDER BY Loss DESC;

# Q11. Which attack type affects the most users?
SELECT Attack_Type,
       SUM(Number_of_Affected_Users) AS Users
FROM cyber_attacks
GROUP BY Attack_Type
ORDER BY Users DESC;

# Q12. Which attack type takes longest to resolve?
SELECT Attack_Type,
       AVG(Incident_Resolution_Time_in_Hours) AS Avg_Time
FROM cyber_attacks
GROUP BY Attack_Type
ORDER BY Avg_Time DESC;

-- SECTION 4: Industry Analysis
# Q13. Which industries are attacked most often?
SELECT `Target _Industry`,
       COUNT(*) AS Incidents
FROM cyber_attacks
GROUP BY `Target _Industry`
ORDER BY Incidents DESC;

# Q14. Which industry loses the most money?
SELECT `Target _Industry`,
       SUM(Financial_Loss) AS Total_Loss
FROM cyber_attacks
GROUP BY `Target _Industry`
ORDER BY Total_Loss DESC;

# Q15. Which industry has the highest average incident cost?
SELECT `Target _Industry`,
       AVG(Financial_Loss) AS Avg_Loss
FROM cyber_attacks
GROUP BY `Target _Industry`
ORDER BY Avg_Loss DESC;

# Q16. Which industry experiences the greatest user impact?
SELECT `Target _Industry`,
       SUM(Number_of_Affected_Users) AS Users
FROM cyber_attacks
GROUP BY `Target _Industry`
ORDER BY Users DESC;

-- SECTION 5: Vulnerability Analysis
# Q17. Which vulnerabilities are most exploited?
SELECT Security_Vulnerability_Type,
       COUNT(*) AS Frequency
FROM cyber_attacks
GROUP BY Security_Vulnerability_Type
ORDER BY Frequency DESC;

# Q18. Which vulnerability causes the highest losses?
SELECT Security_Vulnerability_Type,
       SUM(Financial_Loss) AS Loss
FROM cyber_attacks
GROUP BY Security_Vulnerability_Type
ORDER BY Loss DESC;

# Q19. Which vulnerability affects the most users?
SELECT Security_Vulnerability_Type,
       SUM(Number_of_Affected_Users) AS Users
FROM cyber_attacks
GROUP BY Security_Vulnerability_Type
ORDER BY Users DESC;

-- SECTION 6: Defense Mechanism Analysis
#Q20. Which defense mechanism is used most frequently?
SELECT Defense_Mechanism_Used,
       COUNT(*) AS Usage_Count
FROM cyber_attacks
GROUP BY Defense_Mechanism_Used
ORDER BY Usage_Count DESC;

# Q21. Which defense mechanism provides fastest resolution?
SELECT Defense_Mechanism_Used,
       AVG(Incident_Resolution_Time_in_Hours) AS Avg_Time
FROM cyber_attacks
GROUP BY Defense_Mechanism_Used
ORDER BY Avg_Time;

#Q22. Which defense mechanism is associated with lowest losses?
SELECT Defense_Mechanism_Used,
       AVG(Financial_Loss) AS Avg_Loss
FROM cyber_attacks
GROUP BY Defense_Mechanism_Used
ORDER BY Avg_Loss;

-- SECTION 7: Trend Analysis
# Q23. Are cyberattacks increasing over time?
SELECT Year,
       COUNT(*) AS Total_Attacks
FROM cyber_attacks
GROUP BY Year
ORDER BY Year;

# Q24. How have financial losses changed over time?
SELECT Year,
       SUM(Financial_Loss) AS Total_Loss
FROM cyber_attacks
GROUP BY Year
ORDER BY Year;

# Q25. How has user impact changed over time?
SELECT Year,
       SUM(Number_of_Affected_Users) AS Users
FROM cyber_attacks
GROUP BY Year
ORDER BY Year;

-- SECTION 8: Advanced SQL (CTE + Window Functions)
# Q26. Rank countries by financial losses
SELECT Country,
       SUM(Financial_Loss) AS Total_Loss,
       DENSE_RANK() OVER(
           ORDER BY SUM(Financial_Loss) DESC
       ) AS Loss_Rank
FROM cyber_attacks
GROUP BY Country;

# Q27. Find Top 5 most expensive incidents
SELECT *
FROM cyber_attacks
ORDER BY Financial_Loss DESC
LIMIT 5;
# Q28. Find each country's contribution to total losses
WITH total AS (
    SELECT SUM(Financial_Loss) AS grand_total
    FROM cyber_attacks
)

SELECT Country,
       SUM(Financial_Loss) AS Country_Loss,
       ROUND(
           SUM(Financial_Loss)*100/
           (SELECT grand_total FROM total),
           2
       ) AS Percentage
FROM cyber_attacks
GROUP BY Country
ORDER BY Percentage DESC;

# Q29. Identify above-average loss incidents
SELECT *
FROM cyber_attacks
WHERE Financial_Loss >
(
    SELECT AVG(Financial_Loss)
    FROM cyber_attacks
);

# Q30. Find the most costly attack type in every country
WITH ranked AS
(
SELECT Country,
       Attack_Type,
       SUM(Financial_Loss) AS Loss,
       ROW_NUMBER() OVER
       (
         PARTITION BY Country
         ORDER BY SUM(Financial_Loss) DESC
       ) AS rn
FROM cyber_attacks
GROUP BY Country, Attack_Type
)

SELECT *
FROM ranked
WHERE rn = 1;
