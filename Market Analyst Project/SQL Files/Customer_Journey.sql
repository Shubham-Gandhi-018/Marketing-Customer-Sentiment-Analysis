Select * From dbo.Customer_Journey
--Total 4011 records

--Common Table Expression to "identify, and highlight duplicate records"
WITH DuplicateRecords As (
	Select
		JourneyID,
		CustomerID,
		ProductID,
		VisitDate,
		Stage,
		Action,
		Duration,
	
	Row_Number() Over (
	-- PARTITION By grouping up the rows "based on the specified columns, who has identical records, but the occurance are more than 1
	Partition By CustomerID, ProductID, VisitDate, Stage, Action
	Order By JourneyID
	) As row_num    -- This creates a new column name 'row_num' where it will show the occurance number of each record.
	From dbo.Customer_journey   -- Specifies the source table from which to select the data
)

Select * From DuplicateRecords 
Where row_num > 1
Order By JourneyID 

-- Converting Stage col's records to Upper case for consistency
-- Below given query is to remove redundant entries, anf keeping only single occurance of those records.
-- Along with it, going to address Duration colummn's snull values by replacing it with an average values.

Select 
	JourneyID, 
	CustomerID,
	ProductID,
	VisitDate,
	Stage,
	Action, 

	COALESCE(Duration, avg_duration) As Duration  -- Replaces 'NULL' durations with the average duration for the corresponding date
	From
	(
		Select
			JourneyID,
			CustomerID,
			ProductID,
			VisitDate,

			Upper(Stage) As Stage, -- Converting Stage col's values to uppercase
			Action,
			Duration,
			Avg(Duration) Over (Partition By VisitDate) As avg_duration, -- calculates the average time, customers spent on that specific date.

			Row_Number() Over (
				Partition By CustomerID, ProductID, VisitDate, Upper(Stage), Action  -- PARTITION By grouping up the rows "based on the specified columns, who has identical records, but the occurance are more than 1
				Order By JourneyID  -- Orders by JourneyID to keep the first occurance of each duplicate
				) As row_num        -- Assigns a row number to each row within the partition to identify duplicates.
				From
					dbo.customer_journey
			) As subquery          -- Name the subquery for reference in the outer query
		Where 
			row_num = 1; -- keeps first occurrence, removes duplicates