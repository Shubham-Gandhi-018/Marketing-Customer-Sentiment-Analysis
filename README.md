****🛒 SmartBasket: Integrated Marketing & Customer Sentiment Analysis****

**📌 Project Overview**
   - This project analyzes SmartBasket’s marketing performance and customer sentiment to uncover why conversion rates are low despite high engagement.
   - It integrates marketing analytics (conversion, engagement, ROI) with customer sentiment insights from reviews, providing a unified view of both the symptoms (what) and the root causes (why).

----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

****🎯 Objectives****
- Analyze marketing campaign performance across products and channels.
- Perform sentiment analysis on customer reviews to identify dissatisfaction drivers.
- Build interactive Power BI dashboards that connect marketing KPIs with customer sentiment insights.
- Provide business recommendations to improve campaign ROI, customer satisfaction, and revenue.

----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

**🛠️ Tech Stack**
- SQL → Data preprocessing & KPI calculations
- Python (Jupyter Notebook) → Sentiment analysis using VADER
- Power BI → Dynamic dashboards & integration of insights
- Tools/Libraries: pandas, numpy, matplotlib, seaborn, nltk (VADER)

----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

**📂 Project Structure**

SmartBasket-Marketing-Sentiment-Analysis/

│

│── SQL Files/

│   ├── Products.sql

│   ├── Customers_Geography.sql             

│   ├── Customer_Reviews.sql

│   ├── Engagement_Data.sql

│   ├── Customer_Journey.sql

│ 

├── Python File/

│   ├── customer_review_sentiments.ipynb                

│   ├── Customer_Reviews_with_Sentiment.CSV          

│

├── Dashboards/

│   ├── Power BI Dashboards.pbix   

│

----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

**📊 Dashboards (Power BI)**
1. Overview Dashboard
   - High-level KPIs (Conversion Rate, Social Media Performance, Customer Reviews).
   - Monthly & product-level breakdowns.
     
2. Conversion Details
   - Funnel analysis: Views → Clicks → Purchases.
   - Conversion by product & month.

3. Social Media Details
   - Views, clicks, likes across months.
   - Blog vs Social Media vs Video content performance.

4. Customer Review Details
   - Distribution of reviews by rating & sentiment.
   - Trends of customer sentiment over time.
   - Text examples of positive & negative reviews.

----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

**🔍 Methodology**

Phase 1: Marketing Analytics
- Preprocessed marketing data (products, customer geography, engagement, customer journey) in SQL.
- Calculated KPIs: Conversion Rate, Engagement, ROI.
- Built funnel analysis (Views → Clicks → Likes → Purchases).


Phase 2: Customer Sentiment Analysis
- Downloaded VADER Lexicon.
- Extracted customer reviews from SQL DB.
- Applied sentiment scoring & categorized reviews as Positive, Negative, Neutral, Mixed.
- Saved enriched dataset as customer_review_sentiments.csv.


Phase 3: Dashboard Integration
- Imported preprocessed data into Power BI.
- Created 4 interactive dashboards to merge marketing & sentiment insights.
- Enabled drill-down by year, month, product, and sentiment category.

----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

**📈 Expected Business Impact**
- Reduce ad spend waste by aligning campaigns with customer expectations.
- Improve conversion rates by addressing friction points (delivery delays, quality).
- Enhance customer loyalty by solving recurring complaints.
- Provide decision-makers with actionable insights via unified dashboards.
  
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

**👨‍💻 Author**

Shubham Mineshkumar Gandhi

🎓 MSc Data Science (University of Regina)

🔗 LinkedIn Profile : https://www.linkedin.com/in/shubham-mineshkumar-gandhi-442950216/
