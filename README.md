#  Global Cybersecurity Threat Intelligence Analysis Using MySQL

##  Overview

This project analyzes global cybersecurity incidents using MySQL to uncover attack patterns, financial impact, industry vulnerabilities, and defense effectiveness.

The project demonstrates SQL-based threat intelligence and business analytics using real-world cybersecurity data.

---

##  Objectives

- Analyze cyberattack trends
- Identify high-risk countries
- Discover vulnerable industries
- Measure financial losses
- Evaluate defense mechanisms
- Perform advanced SQL analytics

---

##  Dataset Information

The dataset contains cybersecurity incidents from multiple countries and industries.

### Features

| Column | Description |
|----------|------------|
| Country | Country where attack occurred |
| Year | Year of incident |
| Attack_Type | Type of cyberattack |
| Target_Industry | Targeted industry |
| Financial_Loss | Monetary damage |
| Number_of_Affected_Users | Impacted users |
| Attack_Source | Source of attack |
| Security_Vulnerability_Type | Exploited vulnerability |
| Defense_Mechanism_Used | Security measure used |
| Incident_Resolution_Time_in_Hours | Resolution time |

---

##  Database Schema

```sql
CREATE TABLE cyber_attacks (
    Incident_ID INT AUTO_INCREMENT PRIMARY KEY,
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
);
```

---

##  Analysis Performed

### Dataset Exploration

- Total incidents
- Total countries
- Total industries
- Years covered

### Country Analysis

- Most attacked countries
- Countries with highest losses
- Countries with highest user impact

### Attack Analysis

- Most common attack types
- Costliest attack types
- Attack types affecting most users

### Industry Analysis

- Most targeted industries
- Industries with highest losses
- Industries with greatest user impact

### Vulnerability Analysis

- Most exploited vulnerabilities
- Highest-loss vulnerabilities

### Defense Mechanism Analysis

- Most used defense mechanisms
- Fastest incident resolution methods

### Trend Analysis

- Attacks by year
- Financial losses by year
- User impact trends

### Advanced SQL

- CTEs
- Window Functions
- Rankings
- Subqueries
- Loss contribution analysis

---

## 🛠 SQL Skills Demonstrated

- SELECT
- WHERE
- GROUP BY
- ORDER BY
- HAVING
- Aggregate Functions
- Subqueries
- CTEs
- Window Functions
- RANK()
- DENSE_RANK()
- ROW_NUMBER()

---

##  Key Outcomes

✔ Identified countries with highest cyberattack activity

✔ Analyzed attack types causing maximum financial losses

✔ Evaluated industry-level cyber risk

✔ Assessed effectiveness of defense mechanisms

✔ Applied advanced SQL analytics techniques

---

##  Author

**Sahil Singh**

Aspiring Data Analyst |  Data Science Enthusiast
