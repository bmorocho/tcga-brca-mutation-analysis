#Q5: Rank the top 5 most mutated genes per mutation type using ROW_NUMBER()

SELECT *
FROM (SELECT Hugo_Symbol, Variant_Classification, COUNT(Hugo_Symbol) AS count_Hugo_Symbol,
		ROW_NUMBER() OVER(PARTITION BY Variant_Classification ORDER BY COUNT(Hugo_Symbol) DESC) AS row_num
	FROM data_mutations
	GROUP BY Hugo_Symbol, Variant_Classification) AS temp_table
WHERE row_num <= 5
;
