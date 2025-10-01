Select * from dbo.products

--------------------------------------------------------------------------------------------

-- Query to categorize products based on their price

Select
      ProductId,
      ProductName,
      Price, 

      Case 
          When Price < 50 then 'Low'
          When Price Between 50 AND 200 Then 'Medium'
          Else 'High'
      End as PriceCategory

from dbo.products
