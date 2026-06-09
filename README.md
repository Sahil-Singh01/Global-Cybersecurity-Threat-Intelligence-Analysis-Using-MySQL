# Global-Cybersecurity-Threat-Intelligence-Analysis-Using-MySQL
Project Overview

Cyberattacks continue to grow in frequency, sophistication, and financial impact across industries worldwide. Organizations face threats ranging from phishing and ransomware attacks to malware infections and exploitation of critical vulnerabilities.

This project leverages SQL and MySQL to analyze a global cybersecurity incident dataset containing thousands of attack records. The goal is to transform raw incident data into actionable intelligence by identifying attack trends, vulnerable industries, financial impact, user exposure, and defense effectiveness.

The project demonstrates how SQL can be used as a powerful analytical tool for cybersecurity risk assessment, threat intelligence, and business decision-making.

Objectives

This project aims to:

Analyze global cyberattack incidents
Identify countries with the highest attack activity
Discover the most targeted industries
Measure financial losses caused by cyberattacks
Evaluate vulnerability exploitation patterns
Assess defense mechanism effectiveness
Analyze user impact across incidents
Monitor cybersecurity trends over time
Apply advanced SQL techniques to generate business insights
Dataset Information

The dataset contains cybersecurity incident records collected across multiple countries and industries.

Features
Column	Description
Country	Country where the attack occurred
Year	Year of the incident
Attack_Type	Type of cyberattack
Target_Industry	Industry targeted
Financial_Loss	Estimated financial damage
Number_of_Affected_Users	Number of impacted users
Attack_Source	Origin/source of attack
Security_Vulnerability_Type	Vulnerability exploited
Defense_Mechanism_Used	Security control used
Incident_Resolution_Time_in_Hours	Time required to resolve incident
Database Schema
Table: cyber_attacks
Incident_ID INT PRIMARY KEY AUTO_INCREMENT,
Country VARCHAR(100),
Year INT,
Attack_Type VARCHAR(100),
Target_Industry VARCHAR(100),
Financial_Loss DECIMAL(15,2),
Number_of_Affected_Users INT,
Attack_Source VARCHAR(100),
Security_Vulnerability_Type VARCHAR(100),
Defense_Mechanism_Used VARCHAR(100),
Incident_Resolution_Time_in_Hours INT
Business Questions Solved
Dataset Exploration
How many cybersecurity incidents are recorded?
How many countries are represented?
How many industries are targeted?
Which years are covered?
Country Analysis
Which countries experience the highest number of attacks?
Which countries suffer the highest financial losses?
Which countries have the greatest user impact?
Which countries have the highest average loss per incident?
Attack Analysis
What are the most common attack types?
Which attack types generate the highest financial damage?
Which attack types affect the most users?
Which attack types require the longest resolution time?
Industry Analysis
Which industries are targeted most frequently?
Which industries experience the greatest losses?
Which industries suffer the largest user impact?
Which industries have the highest average incident cost?
Vulnerability Analysis
Which vulnerabilities are exploited most often?
Which vulnerabilities result in the highest financial losses?
Which vulnerabilities affect the most users?
Defense Mechanism Analysis
Which defense mechanisms are used most frequently?
Which mechanisms provide the fastest incident resolution?
Which defense strategies are associated with lower losses?
Trend Analysis
Are cyberattacks increasing over time?
How have financial losses changed over the years?
How has user impact evolved over time?
Advanced Analysis
Ranking countries by financial losses
Ranking industries by attack frequency
Identifying above-average loss incidents
Finding the most costly cyberattacks
Measuring country contribution to total losses
Determining the costliest attack type in each country
SQL Concepts Demonstrated
Data Exploration
SELECT
DISTINCT
LIMIT
Filtering
WHERE
HAVING
Aggregation
COUNT()
SUM()
AVG()
MIN()
MAX()
Grouping & Sorting
GROUP BY
ORDER BY
Subqueries
Scalar Subqueries
Aggregate Subqueries
Common Table Expressions (CTEs)
WITH country_loss AS (...)

Used for:

Advanced reporting
Percentage calculations
Multi-step analysis
Window Functions
ROW_NUMBER()
RANK()
DENSE_RANK()
OVER()

Used for:

Country rankings
Industry rankings
Incident prioritization
Key Insights Generated

The analysis provides insights into:

Countries facing the highest cybersecurity risk
Industries requiring stronger protection measures
Attack vectors causing maximum damage
Vulnerabilities that require immediate mitigation
Defense mechanisms associated with improved outcomes
Long-term trends in cyber threats

These findings can support:

Cybersecurity planning
Risk management
Incident response strategies
Budget allocation
Security investment decisions
