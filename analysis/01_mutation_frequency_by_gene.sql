#Q1: Which gene has the highest mutation frequency across all samples?

#Solution 1
SELECT Hugo_Symbol, COUNT(Hugo_Symbol)
	OVER(PARTITION BY Hugo_Symbol) AS Hugo_Symbol_frequency
FROM data_mutations
ORDER BY Hugo_Symbol_frequency DESC
LIMIT 1
;

#Solution 2
SELECT Hugo_Symbol, COUNT(Hugo_Symbol) AS Hugo_Symbol_frequency
FROM data_mutations
GROUP BY Hugo_Symbol
ORDER BY Hugo_Symbol_frequency DESC
LIMIT 1
;
