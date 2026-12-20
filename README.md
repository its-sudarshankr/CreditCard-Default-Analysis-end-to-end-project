# CREDIT CARD RISK & DEFAULT ANALYSIS
## Objective
This data analysis project is based on the credit card default dataset taken from UCI Machine Learning repository. Here, we analyzed the main factors that lead to default in credit card bill payments by customers in the month of October. Last 06 months payment history is given based on which we did the analysis of default in October month. And using the insights obtained, we devised default reduction strategies.

## Workflow
- **Dataset loading into MySQL using Python code** : Imported the datasets from local folder and loaded in MySQL database using python sqlalchemy. MySQL database is used to store all versions of data.
- **Data Cleaning in Python** : Table headers are formatted, all numeric codes for demographic columns( like education, marriage etc.) converted into actual textual meanings, checked for duplicates, data types standardized, data quality checked. 
- **Feature Engineering in Python** : Many new variables like utilization ratio, utilization bands, customer risk segments, repayment delay count are added. Outliers found in bill amounts and paid amounts columns. But they are not corrected as this is a financial dataset, which is generally heavily skewed. Cleaned and features packed dataset re-exported to MySQL database.
- **EDA in Python** : This refined dataset is explored and analyzed in Python using visual exploratory tools like Matplotlib and Seaborn.
- **Analytical report in Power BI** : Finally, all the insights which are relevant are used to create a Power BI analytical report. Using this report, important decisions can be made.

![Report Page 1](/Images/Report_Page_1.png)
*Report Page 1*


![Report Page 2](/Images/Report%20Page%202.png)
*Report Page 2*

![Report Page 3](/Images/Report_Page_3.png)
*Report Page 3*

## Key Insights
1. **Overall Default Distribution** : Of the total 30,000 customers, 6,636 customers defaulted in October. 

2. **Customer Risk Segment** : 52.84% HIGH risk customer segment defaulted which makes 2982 customers. This is the highest default rate among all the risk segments.

3. **Repay Status Delay Count** : 
- Customers with repayment status *below 2 in every month* had a 12.75% default rate. Those with status *2 or higher in any month* had a **46.30%** default rate—approximately 3.6 times as high.
- October default rate rises from customers with no delayed months to those delayed in all 06 months.
At 06 delayed months, the default rate reaches **70.3%** from just 11.7% when there is no delay. 

4. **Credit Utilization** : High utilization of credit limit( utilization = bill amount/ credit limit) is consistently associated with higher default rates in October.

5. **Credit Limit** : Highest default volume of 1857 customers occured in 50-100K credit limit band. Whereas in default rate, 10-50K credit limit band leads with 36% default rate.

6. **Demographics** : Customers who are young, in the age group of 21-30 yrs, and studied in University default the most.

## Business Recommendations
1. Customers demonstrating payment **delay of over 01 month** should be classified as **high risk accounts** and they should be subjected to increased monitoring, given their consistently increased probability of default based on historical trends.
2. **Reduce credit exposure of High-Risk customers** by reviewing and, where appropriate, lowering their credit limits. At the same time, increase the credit limit of low risk and moderate risk 1 tier customers who demonstrate strong repayment behavior.  But, monitor the Moderate Risk 1 customers for early signs of delay.
3. Customers with **utilization ratio of above 50%** should be kept under enhanced monitoring. While high utilization alone may not indicate risky behavior when payments are made on time, any signs of payment delay should trigger review of credit exposure and other risk mitigation measures.
4. Customers in the age group of **21-30 years** should be prioritized for repayment monitoring and active engagement, especially the customers who studied in **university** as they form largest group of default cases. Tailored **financial education and spending-control measures** may reduce the future credit losses within this group.


