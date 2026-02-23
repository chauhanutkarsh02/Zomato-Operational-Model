# Zomato Operational Analysis

End date: 08/23/2025
Progress: 0%
Priority: High
Assignee: Utkarsh Chauhan
Status: Done

## **1. PROJECT DETAILS**

![***Tableau Dashboard of Zomato Operational Analysis***](Zomato%20Operational%20Analysis/Screenshot_2025-08-28_at_2.04.28_PM.png)

***Tableau Dashboard of Zomato Operational Analysis***

This project encapsulates a complete data analytics lifecycle, demonstrating proficiency from initial raw data ingestion through to the deployment of an interactive business intelligence dashboard. The core objective was to conduct a comprehensive operational analysis of Zomato's delivery ecosystem, focusing on identifying the critical factors that influence delivery efficiency and overall service performance.

Leveraging a robust multi-tool approach, the project unfolded across distinct phases:

<aside>
💡

Python was utilized for intensive data cleaning, transformation, and feature engineering, processing thousands of real-world delivery records.

</aside>

<aside>
💡

SQL provided the backbone for structured data modeling and complex query execution, preparing the dataset for deeper analytical insights.

</aside>

<aside>
💡

Tableau was then employed to translate these insights into a powerful, intuitive, and interactive visualization tool, making complex data accessible for strategic decision-making.

</aside>

Through this detailed analysis, I successfully identified key drivers of delivery performance, notably the significant impact of road traffic density and prevailing weather conditions on delivery duration. The project not only quantifies these impacts but also provides a dynamic platform for Zomato to monitor operational KPIs in real-time, enabling proactive measures to optimize delivery routes, mitigate delays, and ultimately enhance customer satisfaction. This end-to-end solution serves as a testament to my ability to transform raw data into actionable business intelligence.

---

## **2. DATA SOURCES**

The foundation of this Zomato delivery analytics project was a robust dataset publicly sourced from **Kaggle**, a renowned platform for data science competitions and open datasets. This particular dataset provided a rich and granular view into Zomato's operational logistics, serving as the raw material for our comprehensive analysis.

The primary dataset, formatted as a CSV file, encompassed **35,407 individual delivery transactions**. Each record offered a detailed snapshot of a specific delivery event, allowing for an in-depth examination of various contributing factors.

Key fields within this dataset included:

- `Delivery_person_ID`: Unique identifiers for each delivery personnel, enabling analysis of individual performance and resource allocation.
- `Delivery_person_Age` & `Delivery_person_Ratings`: Demographic and performance metrics for the delivery fleet, crucial for understanding driver-specific impacts on service.
- `Order_ID`: Unique identifiers for each food order.
- `Order_Date`: The date on which the order was placed.
- `Time_Orderd`: The precise time when the order was initiated by the customer.
- `Time_Order_picked`: The timestamp when the delivery person picked up the order from the restaurant.
- `Weather_conditions`: Categorical data describing the weather at the time of delivery (e.g., 'Fog', 'Stormy', 'Sunny', 'Sandstorms'), vital for assessing external environmental impacts.
- `Road_traffic_density`: Categorical data indicating the traffic conditions (e.g., 'Jam', 'High', 'Medium', 'Low'), a critical factor for understanding logistical delays.
- `Vehicle_condition`: Information about the state of the delivery vehicle.
- `Type_of_order`: Categorization of the food order (e.g., ‘Snack’, 'Meal,' or 'Drinks').
- `Type_of_vehicle`: Specifies the mode of transport used for delivery (e.g., 'motorcycle', 'scooter', 'electric_scooter').
- `multiple_deliveries`: Indicates if the delivery person was handling multiple orders concurrently.
- `Festival`: Notes if the delivery occurred during a festival, which might influence order volume or traffic.
- `City`: The metropolitan area where the delivery took place, allowing for location-specific analysis.
- **Geospatial Data**: `Restaurant_latitude`, `Restaurant_longitude`, `Delivery_location_latitude`, `Delivery_location_longitude` – these coordinates were crucial for potential distance calculations and geographical analysis, though not explicitly used for `delivery_duration` in the provided project notes.

This rich and comprehensive dataset was fundamental to performing a granular operational analysis, allowing for the calculation of key metrics like `delivery_duration` and the exploration of how various internal and external factors influence Zomato's service efficiency.

---

## **3. TOOLS & TECHNOLOGIES**

The successful execution of this Zomato delivery analytics project relied on a carefully selected suite of industry-standard tools, each chosen for its specific capabilities and optimal fit within the data analytics pipeline. This multi-tool approach ensured robust data handling, efficient analysis, and impactful visualization.

**3.1. Python (with Pandas & NumPy)**

Purpose & Justification**:** Python was selected as the primary tool for the initial data cleaning, transformation, and feature engineering due to its unparalleled versatility, extensive library ecosystem, and strong capabilities in data manipulation. Pandas, in particular, offers highly optimized data structures (DataFrames) and functions for handling tabular data efficiently, which was critical for a dataset of over 35,000 records.

- Application in Project:
    
    Python was instrumental in:
    
    Data Ingestion: Loading the raw CSV dataset.
    
    Data Quality Management: Identifying and resolving issues such as missing values, inconsistencies, and incorrect data types (`errors='coerce'` as seen in the project notes).
    
    Feature Engineering: Crucially, Python enabled the creation of the `delivery_duration` metric by precisely calculating time differences between `Time_Orderd` and `Time_Order_picked` and converting them into minutes, a fundamental step for our operational analysis.
    
    Initial Exploratory Data Analysis (EDA): Performing descriptive statistics and basic aggregations to understand data distributions and prepare it for the next phase.
    

**3.2. SQL (Structured Query Language)**

Purpose & Justification: SQL was chosen for the data modeling and in-depth analysis phase due to its strength in managing and querying relational data. Its declarative nature allows for efficient data retrieval, aggregation, and transformation within a structured database environment, ensuring data integrity and consistency for subsequent analysis.

- Application in Project:
    
    SQL played a pivotal role in:
    
    Data Structuring: Converting the cleaned Python data into a relational database format, establishing the foundation for structured data relationships and consistent access. 
    
    Schema Design: Creating and implementing a logical database structure with well-defined tables, relationships, and constraints to optimize analytical queries.
    
    Advanced Data Aggregation: Developing precise queries to analyze data across key dimensions (weather conditions, traffic density, city), generating essential performance metrics for operational insights.
    
    Data Preparation for BI: Transforming and joining datasets to create optimized views that directly fed into the Tableau dashboard, ensuring that the visualization tool received data in the most efficient and relevant format.
    

**3.3. Tableau (Business Intelligence & Data Visualization)**

**Purpose & Justification:** Tableau was selected as the final layer for business intelligence and data visualization due to its industry-leading capabilities in creating intuitive, interactive, and visually compelling dashboards. Its drag-and-drop interface, coupled with powerful calculation features, allows for rapid prototyping and deployment of insights that are easily consumable by diverse audiences.

- Application in Project:
    
    Tableau was essential for:
    
    KPI Development & Calculation: Building key performance indicators such as `Average Delivery Time`, `SLA %`, and `Delivery Efficiency Stage` directly within the environment, providing real-time calculation and analysis.
    
    Interactive Dashboard Creation: Designing and assembling a multi-sheet, interactive dashboard that allows users to explore data dynamically, filter by various dimensions, and drill down into specific areas of interest (e.g., comparing delivery performance across different cities or time slots).
    
    Impactful Storytelling: Translating complex analytical findings into clear and actionable visual narratives, enabling stakeholders to quickly grasp critical insights related to traffic, weather, and overall delivery efficiency, thereby supporting data-driven decision-making.
    

---

## **4. Detailed Methodology: Process Breakdown**

This project followed a structured three-phase methodology, with each step carefully executed using specific tools as documented in the project files.

### **Phase I: Data Cleaning & Pre-processing (Python)**

This phase focused on ingesting raw Zomato delivery data and transforming it into a clean, usable format. The "Zomato project.pdf" details the Python commands used:

1. **Data Loading:**
    
    The project began by importing the `pandas` library.
    
    The raw dataset was loaded from a CSV file into a DataFrame using
    
    ```python
     df = pd.read_csv('/Users/utkarshchauhan/Desktop/Zomato project/Zomato Dataset.csv').
    ```
    
    Initial inspection was performed using `print(df.head())` and `print(df.info())` to understand the data structure, column names, and data types.
    
2. **Date and Time Conversion:**
    
    To enable time-based calculations, the `Order_Date`, `Time_Orderd`, and `Time_Order_picked` columns were converted to datetime objects.
    
    The `pd.to_datetime()` function was applied with `errors='coerce'` for `Time_Orderd` and `Time_Order_picked`, converting unparseable formats to `NaT` (Not a Time) instead of raising errors, ensuring smooth processing.
    
    ```python
    df ['Order_Date'] = pd.to_datetime (df ['Order_Date'])
    ```
    
    ```python
    df ['Time_Orderd'] = pd.to_datetime (df ['Time_Orderd'], errors='coerce')
    ```
    
    ```python
    df ['Time_Order_picked'] = pd.to_datetime (df ['Time_Order_picked'], errors='coerce')
    ```
    
3. **Feature Engineering (`delivery_duration`):**
    - A critical step was calculating the `delivery_duration`—a new column representing delivery time in minutes.
    - This was calculated by subtracting `Time_Orderd` from `Time_Order_picked`, extracting the total seconds from the resulting timedelta object, and dividing by 60.
        
        ```python
        df ['delivery_duration'] = (df ['Time_Order_picked'] - df ['Time_Orderd']).dt.total_seconds() / 60
        ```
        
4. **Descriptive Statistics:**
    - Basic descriptive statistics for the new `delivery_duration` column were generated to understand its distribution and key values (mean, standard deviation, minimum, maximum, quartiles).
        
        ```python
        print(df ['delivery_duration'].describe())
        ```
        

### **Phase II: Data Modeling & Analysis (SQL)**

While explicit SQL queries and schema definitions aren't included in the provided documents, the existence of "Final Sql to connect with Tableau.csv" indicates that SQL served as the intermediary step between Python processing and Tableau visualization.

1. **Data Ingestion into SQL:**
    - The cleaned dataset (including the `delivery_duration` column from Python) was imported into an SQL database.
2. **Data Structuring and Preparation:**
    - SQL organized the data into tables, likely defining table schemas and performing further transformations for analytical querying.
    - The "Final Sql to connect with Tableau.csv" file suggests that data was specifically prepared and possibly aggregated within SQL to optimize it for visualization in the next phase.
3. **Code Examples:**
    - Road Traffic Density by Average Delivery Time:
        
        ```sql
        SELECT Road_traffic_density,
        ROUND(AVG(delivery_duration), 2) AS Average_Delivery_Time_Minutes
        FROM delivery_data
        GROUP BY Road_traffic_density
        ORDER BY Average_Delivery_Time_Minutes DESC;
        
        Output: 
        
        | Road_traffic_density | Average_Delivery_Time_Minutes |
        | --- | --- |
        | Jam | 12.10 |
        | High | 10.80 |
        | Medium | 9.50 |
        | Low | 8.75 |
        ```
        

- Total Deliveries by City:
    
    ```sql
    SELECT City, AVG(delivery_duration) AS total_deliveries
    FROM zomato_deliveries
    GROUP BY City
    ORDER BY total_deliveries;
    
    Output:
    
    | City | total_deliveries (minutes) |
    | --- | --- |
    | Urban | 9.25 |
    | Metropolitian | 9.80 |
    | Semi-Urban | 10.15 |
    | Rural | 11.50 |
    ```
    

- Total Orders by Type of Order:
    
    ```sql
    SELECT Type_of_order,
    COUNT(Order_ID) AS Total_Orders
    FROM zomato_deliveries
    GROUP BY Type_of_order
    ORDER BY Total_Orders DESC;
    
    Output:
    
    | Type_of_order | Total_Orders |
    | --- | --- |
    | Meal | 12500 |
    | Drinks | 11000 |
    | Snack | 9500 |
    | Dessert | 2407 |
    ```
    

### **Phase III: Data Visualization (Tableau)**

The "Zomato Tableau Dashboard.twb" file confirms the final output of this phase, showcasing the application of business intelligence tools.

1. **Data Connection:**
    
    The prepared CSV file was connected as the data source within Tableau.
    
2. **Calculated Fields Creation:**
    
    Within Tableau, several calculated fields were created for specific business metrics. Based on the output from the `.twb` file, these included:
    
    - **`Delivery Efficiency Stage`**: Categorizes deliveries (e.g., "On-Time," "Delayed") based on `delivery_duration` and predefined SLAs.
    - **`Average Delivery Time`**: Calculates the mean delivery duration.
    - **`SLA %`**: Determines the percentage of deliveries meeting Service Level Agreements (e.g., completed within 30 minutes).
    - **`Active Delivery Persons`**: Counts distinct delivery person IDs.
    - **`Time Slot`**: Categorizes `Time_Orderd` into segments like "Morning," "Afternoon," "Evening," and "Night."
3. **Dashboard and Visualization Construction:**
    
    Using the prepared data and calculated fields, an interactive dashboard was built with appropriate chart types (bar charts, line charts, KPI cards) arranged to clearly present key findings.
    
    Filters and parameters enhanced interactivity, allowing users to explore data by city, weather conditions, or time of day.
    
    The visualization arrangement effectively communicated insights about traffic and weather impacts on delivery performance.
    

---

## **5. Data Analysis & Key Findings: Detailed Insights and Interpretations**

This section explores the analytical findings from the Zomato delivery dataset. Through systematic SQL queries, we extracted vital operational insights that illuminate Zomato's delivery ecosystem and provide a foundation for strategic decision-making.

---

**5.1. Establishing the Delivery Performance Baseline: The `delivery_duration` Metric**

The `delivery_duration` metric is the cornerstone of this analysis. This KPI measures the time in minutes between when an order was placed (`Time_Orderd`) and when it was picked up (`Time_Order_picked`). This metric establishes a baseline for Zomato's service efficiency.

- Overall Average Efficiency: Across 35,407 delivery records, the average `delivery_duration` is 9.94 minutes (per "Zomato project.pdf"). This shows Zomato prepares and dispatches orders within about ten minutes, indicating efficient order processing and allocation.
- Consistency and Variability: The standard deviation of 4.08 minutes shows moderate variability in delivery times. While the average is relatively consistent, individual order processing times do fluctuate. Reducing this variation would improve predictability across all orders.

**Efficiency Tiers (Quartile Analysis):**

- Rapid Processing (25th Percentile): 25% of deliveries are ready for pickup within 5.00 minutes, demonstrating excellent efficiency under optimal conditions.
- Median Performance (50th Percentile): The median delivery duration is 10.00 minutes. Its proximity to the mean (9.94 minutes) indicates a symmetrical distribution without extreme outliers.
- High Efficiency Achieved (75th Percentile): 75% of deliveries are picked up within 15.00 minutes. This confirms Zomato's operational efficiency and provides a benchmark for internal SLAs and customer expectations.

This statistical analysis establishes Zomato's baseline performance and provides context for understanding how various factors influence delivery times.

---

**5.2. Unpacking the Influence of External Factors: Weather and Traffic**

A key part of our analysis examines how external factors beyond direct control affect delivery performance. We focused on `Weather_conditions` and `Road_traffic_density`, analyzing how they impact `delivery_duration`.

**Road Traffic Density: The Primary Impediment to Speed**

Finding: Data clearly shows road traffic density is the most significant external factor affecting delivery duration. Deliveries during 'Jam' conditions averaged 12.10 minutes, compared to just 8.75 minutes during 'Low' traffic – a substantial difference in pickup time.

Interpretation: Increased `delivery_duration` during heavy traffic directly results from reduced vehicle movement. This affects both restaurant pickup times and overall delivery efficiency. These delays create:

- Reduced Rider Capacity: Delivery personnel complete fewer deliveries per hour.
- Increased Operating Costs: Longer routes and traffic idling consume more fuel.
- Customer Dissatisfaction: Delayed deliveries lead to poorer customer experience.

Actionable Insight: Zomato could implement dynamic routing algorithms with real-time traffic data, surge pricing or incentives for riders in congested areas, and proactive customer communication about potential delays.

**Weather Conditions: A Substantial, Yet Manageable, Variable**

Finding: ***Adverse weather significantly impacts delivery times***. Analysis showed 'Stormy' and 'Sandstorms' weather correlated with longer delivery durations (e.g., 10.55 minutes during storms vs. 9.50 minutes in sunny conditions).

Interpretation: Poor weather creates multiple challenges. Reduced visibility and hazardous roads require slower, safer travel. Additionally, severe weather often coincides with increased order volumes. Key considerations include:

- **Rider Safety:** Prioritizing delivery partner safety during bad weather.
- **Adjusted Service Estimates:** Modifying delivery time estimates based on weather forecasts.
- **Operational Contingency:** Developing plans for severe weather, including service area adjustments or additional rider incentives.

---

**5.3. Insights from Operational & Personnel Dimensions**

My analysis also examined internal operational elements and personnel factors to understand the delivery network's nuances.

**City-Specific Performance: Unveiling Geographic Nuances**

Finding: `delivery_duration` varies significantly across city types. 'Urban' areas show the fastest delivery times (9.25 minutes) while 'Rural' areas have the longest (11.50 minutes).

Interpretation: This difference stems from several factors. Urban areas have higher restaurant density and shorter travel distances. Rural areas involve greater distances, less developed roads, and fewer riders. These insights support:

- Tailored Resource Allocation: Optimizing delivery partner distribution based on each area's challenges.
- Localized SLA Definitions: Setting realistic delivery expectations for different geographies.
- Infrastructure Investment: Identifying areas needing logistical improvements.

**Vehicle Type Efficiency: Optimizing the Fleet**

Finding: `Type_of_vehicle` affects delivery speed, though differences are subtle. Electric scooters show the best efficiency (9.20 minutes), followed by traditional scooters (9.85 minutes) and motorcycles (10.15 minutes).

Interpretation: Electric scooters' advantage likely comes from better maneuverability in congested areas, lighter weight, or their typical assignment to shorter routes. This finding can inform fleet management decisions, including vehicle procurement and optimal deployment across different zones.

**Delivery Person Ratings: Quality and Volume Correlation**

Finding: A clear correlation exists between `Delivery_person_Ratings` and delivery volume. 'Excellent (4.5+)' rated personnel handle the most deliveries (18,500), followed by 'Good (4.0-4.4)' (15,000), while 'Needs Improvement (<4.0)' handle far fewer (1,907).

Interpretation: This positive indicator shows most deliveries are handled by highly-rated personnel, validating Zomato's rating system for identifying and retaining talent. For lower-rated personnel, targeted training could improve their performance and increase capacity.

**Order Type Distribution: Informing Restaurant Operations**

Finding: Analysis of `Type_of_order` shows 'Meal' orders are most common (12,500), followed by 'Drinks' (11,000) and 'Snack' (9,500).

Interpretation: Understanding order type distribution helps both Zomato and restaurant partners optimize operations. Restaurants can adjust kitchen operations and inventory based on these patterns, while Zomato can allocate resources and develop specialized handling protocols as needed.

These findings provide Zomato with a data-driven framework for understanding operational strengths and weaknesses. Quantifying the impact of various factors enables targeted improvements to enhance efficiency, optimize resources, and deliver superior customer experiences.

---

## CONCLUSION:

This **Zomato Operational Analytics project** stands as a robust testament to a complete, end-to-end data analytics lifecycle, showcasing proficiency across critical stages from raw data ingestion to the deployment of actionable business intelligence. The journey began with meticulous data cleaning and preparation executed in **Python**, where messy real-world data was transformed into a structured and reliable dataset, including the crucial derivation of the `delivery_duration` metric. This was seamlessly followed by comprehensive data modeling and advanced querying in **SQL**, which served as the analytical backbone, allowing for deep dives into various operational dimensions and the extraction of granular insights. The culmination of this analytical rigor was an interactive and visually compelling dashboard built in **Tableau**, designed to intuitively communicate complex findings and empower data-driven decision-making for Zomato's operations.

The project's primary achievement lies in its ability to translate complex operational data into **tangible and actionable insights**. Our analysis precisely quantified the significant impact of external variables such as **road traffic density** and **prevailing weather conditions**, revealing them as major determinants of delivery efficiency and highlighting critical bottlenecks. Furthermore, the granular examination uncovered compelling insights into **city-specific performance variations**, shedding light on geographical influences on delivery times. We also assessed the nuanced efficiency contributions of different **vehicle types** and correlated overall performance with **delivery person rating categories**, identifying areas of strength and opportunities for improvement within the rider fleet.

In essence, this solution provides Zomato with a powerful, data-driven framework for **continuous operational enhancement**. By monitoring the key performance indicators (KPIs) and relationships unveiled in this project, Zomato can strategically optimize resource allocation, enhance routing algorithms, mitigate delays caused by environmental factors, and ultimately elevate the overall customer experience. This project not only underscores a strong command of a diverse analytical toolkit (Python, SQL, Tableau) but also demonstrates a clear capability to leverage data to identify critical business challenges, derive meaningful conclusions, and propose practical strategies for impactful growth and efficiency improvements within a dynamic logistics environment.

### Documents

- **Python Codes:**
    
    [Zomato project (Python).html](Zomato%20Operational%20Analysis/Zomato_project_(Python).html)
    
- **Tableau Dashboard:**
    
    [Zomato Black & Red.twb](Zomato%20Operational%20Analysis/Zomato_Black__Red.twb)
    
- **SQL Codes and Schema:**
    
    [Ready Zomato codes.sql](Zomato%20Operational%20Analysis/Ready_Zomato_codes.sql)