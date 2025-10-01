Select * From dbo.engagement_data

--Query to clean and normalize the engagement_data table
--such as: ContentType: convert all categories it into UPPER case, and remoce Newsletter category, as it is not helpful for this project.
---------- EngagementDate: change the format of it like: 'dd.MM.yyyy'.
---------- ViewsClicksCombined: Separate out this single column into 2 different Columns like: Views, and Clicks

Select
	  EngagementID, 
	  ContentID,
	  CampaignID,
	  ProductID,
	  Upper(Replace(ContentType, 'Socialmedia', 'SOCIAL MEDIA')) As ContentType,
	  Left(ViewsClicksCombined, CHARINDEX('-', ViewsClicksCombined) -1) As Views,
	  Right(ViewsClicksCombined, Len(ViewsClicksCombined) - CharIndex('-', ViewsClicksCombined)) As Clicks,
	  Likes,
	  Format(Convert(Date, EngagementDate), 'dd.MM.yyyy') As EngagementDate
From dbo.engagement_data
Where ContentType != 'Newsletter';