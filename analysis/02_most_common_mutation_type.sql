#Q2: What is the most common mutation type in the dataset?

SELECT Variant_Classification, COUNT(Variant_Classification) AS Variant_Classification_frequency
FROM data_mutations
GROUP BY Variant_Classification
ORDER BY Variant_Classification_frequency DESC
LIMIT 1
;
