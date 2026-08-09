#Identify which columns have 'blanks'

SELECT 
	COUNT(CASE
		WHEN Hugo_Symbol = '' THEN 1
		END) AS Hugo_Symbol_blank_count,
	COUNT(CASE
		WHEN Chromosome = '' THEN 1
		END) AS Chromosome_blank_count,
	COUNT(CASE
		WHEN Variant_Classification = '' THEN 1
		END) AS Variant_Classification_blank_count,
	COUNT(CASE
		WHEN Variant_Type = '' THEN 1
		END) AS Variant_Type_blank_count,
	COUNT(CASE
		WHEN Tumor_Sample_Barcode = '' THEN 1
		END) AS Tumor_Sample_Barcode_blank_count
FROM data_mutations
;
