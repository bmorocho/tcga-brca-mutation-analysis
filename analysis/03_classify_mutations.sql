#Q3: Classify mutations into silent vs non-silent using CASE WHEN and count each

SELECT
	COUNT(CASE
			WHEN Variant_Classification = 'Silent' THEN 1
            END) AS silent_count,
	COUNT(CASE
			WHEN Variant_Classification != 'Silent' THEN 1
            END) AS non_silent_count
FROM data_mutations
;
