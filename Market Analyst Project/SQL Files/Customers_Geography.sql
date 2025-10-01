  Select * from dbo.customers

  Select * from dbo.geography

  --****************************************************************************************

  -- Query to categorize customers based on their age,
  -- and joined both tables based on a common column called: GeographyID

  Select c.CustomerId,
		 c.CustomerName,
		 c.Email,
		 c.Gender,
		 c.Age,

		 Case
			 When c.Age < 21 then 'Teenagers'
			 When c.Age Between 21 And 40 then 'Young'
			 When c.Age Between 41 And 50 then 'Senior'
			 Else 'Old'
		End As AgeCategory,

		g.Country,
		g.City

  From 
	  dbo.customers as c
  Left Join
	  dbo.geography as g

  On
     c.GeographyID = g.GeographyID;    



