 USE crowdfunding;
 
 -- 1.Epoch_Time
 SELECT 
    id,
    FROM_UNIXTIME(created_at) AS created_date,
    FROM_UNIXTIME(deadline) AS deadline_date,
    FROM_UNIXTIME(updated_at) AS updated_date,
    FROM_UNIXTIME(state_changed_at) AS state_changed_date,
    FROM_UNIXTIME(successful_at) AS successful_date,
    FROM_UNIXTIME(launched_at) AS launched_date
FROM projects
LIMIT 10;

-- 2.Calendar
CREATE TABLE calendar (
    full_date DATE,
    year INT,
    monthno INT,
    monthfullname VARCHAR(20),
    quarter VARCHAR(2),
    yearmonth VARCHAR(10),
    weekdayno INT,
    weekdayname VARCHAR(20),
    financial_month VARCHAR(5),
    financial_quarter VARCHAR(5)
);
SELECT 
    MIN(DATE(FROM_UNIXTIME(created_at))) AS min_date,
    MAX(DATE(FROM_UNIXTIME(created_at))) AS max_date
FROM projects;
SET SESSION cte_max_recursion_depth = 100000;
INSERT INTO calendar (full_date)
WITH RECURSIVE date_range AS (
    SELECT MIN(DATE(FROM_UNIXTIME(created_at))) AS dt
    FROM projects
    
    UNION ALL
    
    SELECT DATE_ADD(dt, INTERVAL 1 DAY)
    FROM date_range
    WHERE dt < (
        SELECT MAX(DATE(FROM_UNIXTIME(created_at))) 
        FROM projects
    )
)
SELECT dt FROM date_range;
SET SQL_SAFE_UPDATES = 0;
UPDATE calendar
SET
 year = YEAR(full_date),
 monthno = MONTH(full_date),
 monthfullname = MONTHNAME(full_date),
 quarter = CONCAT('Q', QUARTER(full_date)),
 yearmonth = DATE_FORMAT(full_date, '%Y-%b'),
 weekdayno = WEEKDAY(full_date) + 1,
 weekdayname = DAYNAME(full_date),

 -- Financial Month (April = FM1)
 financial_month = CONCAT('FM',
     CASE 
        WHEN MONTH(full_date) >= 4 THEN MONTH(full_date) - 3
        ELSE MONTH(full_date) + 9
     END
 ),

 -- Financial Quarter
 financial_quarter = CONCAT('FQ',
     CASE 
        WHEN MONTH(full_date) BETWEEN 4 AND 6 THEN 1
        WHEN MONTH(full_date) BETWEEN 7 AND 9 THEN 2
        WHEN MONTH(full_date) BETWEEN 10 AND 12 THEN 3
        ELSE 4
     END
 );
 SELECT 
    p.id,
    c.full_date,
    c.year,
    c.monthfullname,
    c.quarter,
    p.pledged
FROM projects p
JOIN calendar c
ON DATE(FROM_UNIXTIME(p.created_at)) = c.full_date;

-- 3.Data Model
ALTER TABLE creator 
ADD PRIMARY KEY (id);

ALTER TABLE location 
ADD PRIMARY KEY (id);

ALTER TABLE category 
ADD PRIMARY KEY (id);
CREATE INDEX idx_creator ON projects(creator_id);
CREATE INDEX idx_location ON projects(location_id);
CREATE INDEX idx_category ON projects(category_id);
SELECT id, COUNT(*) 
FROM creator
GROUP BY id
HAVING COUNT(*) > 1;
ALTER TABLE creator ADD PRIMARY KEY (id);
SHOW TABLE STATUS WHERE Name IN ('projects','creator','location','category');
ALTER TABLE creator MODIFY id BIGINT;
ALTER TABLE projects MODIFY creator_id BIGINT;

ALTER TABLE location MODIFY id BIGINT;
ALTER TABLE projects MODIFY location_id BIGINT;

ALTER TABLE category MODIFY id BIGINT;
ALTER TABLE projects MODIFY category_id BIGINT;
SHOW INDEX FROM projects;
SELECT COUNT(*) AS missing_creators
FROM projects p
LEFT JOIN creator c 
ON p.creator_id = c.id
WHERE c.id IS NULL;
INSERT INTO creator (id, name)
SELECT DISTINCT p.creator_id, 'Unknown'
FROM projects p
LEFT JOIN creator c 
ON p.creator_id = c.id
WHERE c.id IS NULL;
SELECT COUNT(*) 
FROM projects p
LEFT JOIN creator c 
ON p.creator_id = c.id
WHERE c.id IS NULL;
ALTER TABLE projects
ADD CONSTRAINT fk_creator 
FOREIGN KEY (creator_id) REFERENCES creator(id);
SELECT COUNT(*) AS missing_location
FROM projects p
LEFT JOIN location l 
ON p.location_id = l.id
WHERE l.id IS NULL;
INSERT INTO location (id, name)
SELECT DISTINCT p.location_id, 'Unknown'
FROM projects p
LEFT JOIN location l 
ON p.location_id = l.id
WHERE l.id IS NULL;
INSERT INTO location 
(id, displayable_name, type, name, state, short_name, is_root, country, localized_name)

SELECT DISTINCT 
    p.location_id,
    'Unknown',
    'Unknown',
    'Unknown',
    NULL,
    'UNK',
    0,
    'UNK',
    'Unknown'
FROM projects p
LEFT JOIN location l 
ON p.location_id = l.id
WHERE l.id IS NULL;
SELECT COUNT(*) 
FROM projects p
LEFT JOIN location l 
ON p.location_id = l.id
WHERE l.id IS NULL;
ALTER TABLE projects
ADD CONSTRAINT fk_location 
FOREIGN KEY (location_id) REFERENCES location(id);
SHOW CREATE TABLE location;
ALTER TABLE location ADD PRIMARY KEY (id);
DESC location;
DESC projects;
CREATE INDEX idx_location ON projects(location_id);
ALTER TABLE projects
ADD CONSTRAINT fk_location 
FOREIGN KEY (location_id) REFERENCES location(id);
SELECT COUNT(*) AS missing_category
FROM projects p
LEFT JOIN category c 
ON p.category_id = c.id
WHERE c.id IS NULL;
ALTER TABLE projects
ADD CONSTRAINT fk_category 
FOREIGN KEY (category_id) REFERENCES category(id);

SELECT 
    (SELECT COUNT(*) FROM projects p LEFT JOIN creator c ON p.creator_id = c.id WHERE c.id IS NULL) AS creator_issue,
    
    (SELECT COUNT(*) FROM projects p LEFT JOIN location l ON p.location_id = l.id WHERE l.id IS NULL) AS location_issue,
    
    (SELECT COUNT(*) FROM projects p LEFT JOIN category c ON p.category_id = c.id WHERE c.id IS NULL) AS category_issue;    
    -- 4.Goal_USD
    ALTER TABLE projects 
ADD goal_usd DOUBLE;
UPDATE projects
SET goal_usd = goal * static_usd_rate;
SELECT goal, static_usd_rate, goal_usd
FROM projects
LIMIT 10;
SELECT 
    SUM(pledged) AS total_pledged,
    SUM(pledged * static_usd_rate) AS total_usd
FROM projects;
SELECT 
    currency,
    SUM(pledged * static_usd_rate) AS total_usd_raised
FROM projects
GROUP BY currency;

-- 5. (a)Total_Project_by_Outcomes
SELECT 
    state AS outcome,
    COUNT(*) AS total_projects
FROM projects
GROUP BY state
ORDER BY total_projects DESC;

-- 5. (b)Total_Project_by_Location
SELECT 
    l.displayable_name AS location_name,
    l.country,
    COUNT(p.id) AS total_projects
FROM projects p
LEFT JOIN location l
    ON p.location_id = l.id
GROUP BY l.displayable_name, l.country
ORDER BY total_projects DESC;

-- 5. (c)Total_Projects_by_Category
SELECT 
    c.name AS category_name,
    COUNT(p.id) AS total_projects
FROM projects p
LEFT JOIN category c 
    ON p.category_id = c.id
GROUP BY c.name
ORDER BY total_projects DESC;

--  5. (d)Total_Projects_by_Year_Quarter_Months
SELECT 
    c.year,
    c.monthfullname AS month,
    c.quarter,
    COUNT(p.id) AS total_projects
FROM projects p
JOIN calendar c 
    ON DATE(FROM_UNIXTIME(
        CAST(REPLACE(p.created_at, 'Created at', '') AS UNSIGNED)
    )) = c.full_date
GROUP BY 
    c.year,
    c.monthno,
    c.monthfullname,
    c.quarter
ORDER BY 
    c.year,
    c.monthno;
    
    -- 6. (a)Successful_Projects_Amount_Raised
    SELECT 
    COUNT(id) AS successful_projects,
    SUM(pledged) AS total_amount_raised,
    SUM(pledged * static_usd_rate) AS total_amount_raised_usd
FROM projects
WHERE state = 'successful';

-- 6.(b)Successful_Projects_No_Of_Backers
SELECT 
    COUNT(*) AS number_of_successful_projects
FROM projects
WHERE state = 'successful';
SELECT 
    c.name AS category,
    COUNT(p.id) AS successful_projects,
    SUM(p.pledged * p.static_usd_rate) AS total_usd_raised
FROM projects p
JOIN category c 
    ON p.category_id = c.id
WHERE p.state = 'successful'
GROUP BY c.name
ORDER BY total_usd_raised DESC;

-- 6. (c)Avg_Days_Of_Successful_Projects
SELECT 
    AVG(DATEDIFF(
        DATE(FROM_UNIXTIME(successful_at)),
        DATE(FROM_UNIXTIME(created_at))
    )) AS avg_days_successful_projects
FROM projects
WHERE state = 'successful'
  AND successful_at IS NOT NULL;
  
  -- 7. (a) Top_Successful_Project_Based_On_No_Of_Backers
  SELECT 
    id,
    name,
    backers_count
FROM projects
WHERE state = 'successful'
ORDER BY backers_count DESC
LIMIT 10;

 -- 7. (b) Top_Successful_Project_Based_On_Amount_Raised
 SELECT 
    id,
    name,
    pledged,
    (pledged * static_usd_rate) AS pledged_usd
FROM projects
WHERE state = 'successful'
ORDER BY pledged_usd DESC
LIMIT 10;

-- 8. (a)Percentage_of_Successful_Projects_overall
SELECT 
    COUNT(*) AS total_projects,
    SUM(CASE WHEN state = 'successful' THEN 1 ELSE 0 END) AS successful_projects,
    (SUM(CASE WHEN state = 'successful' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) AS success_percentage
FROM projects;

-- 8. (b)Percentage_of_Successful_Projects_by_Category
SELECT 
    c.name AS category_name,
    
    COUNT(p.id) AS total_projects,
    
    SUM(CASE WHEN p.state = 'successful' THEN 1 ELSE 0 END) AS successful_projects,
    
    (SUM(CASE WHEN p.state = 'successful' THEN 1 ELSE 0 END) * 100.0 / COUNT(p.id)) AS success_percentage

FROM projects p
JOIN category c 
    ON p.category_id = c.id

GROUP BY c.name
ORDER BY success_percentage DESC;

-- 8. (c)Percentage_of_Successful_Projects_by_Year_Month_etc..,
SELECT 
    c.year,
    COUNT(p.id) AS total_projects,
    SUM(CASE WHEN p.state = 'successful' THEN 1 ELSE 0 END) AS successful_projects,
    (SUM(CASE WHEN p.state = 'successful' THEN 1 ELSE 0 END) * 100.0 / COUNT(p.id)) AS success_percentage
FROM projects p
JOIN calendar c 
    ON DATE(FROM_UNIXTIME(
        CAST(REPLACE(p.created_at, 'Created at', '') AS UNSIGNED)
    )) = c.full_date
GROUP BY c.year
ORDER BY c.year;

SELECT 
    c.year,
    c.monthfullname,
    COUNT(p.id) AS total_projects,
    SUM(CASE WHEN p.state = 'successful' THEN 1 ELSE 0 END) AS successful_projects,
    (SUM(CASE WHEN p.state = 'successful' THEN 1 ELSE 0 END) * 100.0 / COUNT(p.id)) AS success_percentage
FROM projects p
JOIN calendar c 
    ON DATE(FROM_UNIXTIME(
        CAST(REPLACE(p.created_at, 'Created at', '') AS UNSIGNED)
    )) = c.full_date
GROUP BY c.year, c.monthno, c.monthfullname
ORDER BY c.year, c.monthno;

SELECT 
    c.year,
    c.quarter,
    COUNT(p.id) AS total_projects,
    SUM(CASE WHEN p.state = 'successful' THEN 1 ELSE 0 END) AS successful_projects,
    (SUM(CASE WHEN p.state = 'successful' THEN 1 ELSE 0 END) * 100.0 / COUNT(p.id)) AS success_percentage
FROM projects p
JOIN calendar c 
    ON DATE(FROM_UNIXTIME(
        CAST(REPLACE(p.created_at, 'Created at', '') AS UNSIGNED)
    )) = c.full_date
GROUP BY c.year, c.quarter
ORDER BY c.year, c.quarter;

-- 8. (d)Percentage_of_Successful_Projects_by_Goal_Range
SELECT 
    CASE 
        WHEN pledged <= 1000 THEN '0-1K'
        WHEN pledged <= 10000 THEN '1K-10K'
        WHEN pledged <= 50000 THEN '10K-50K'
        WHEN pledged <= 100000 THEN '50K-100K'
        ELSE '100K+'
    END AS pledged_range,

    COUNT(*) AS total_projects,

    SUM(CASE WHEN state = 'successful' THEN 1 ELSE 0 END) AS successful_projects,

    SUM(CASE WHEN state = 'successful' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS success_percentage

FROM projects
GROUP BY pledged_range
ORDER BY MIN(pledged);

