#Q4: Find genes with a mutation count higher than the average number of reported mutations in this dataset

#Exploratory step - calculate mutation count
SELECT Hugo_Symbol, COUNT(Hugo_Symbol) AS count_Hugo_Symbol
FROM data_mutations
GROUP BY Hugo_Symbol
;

#Exploratory step - calculate avg mutation count
SELECT AVG(count_Hugo_Symbol) AS avg_Hugo_Symbol
FROM (SELECT Hugo_Symbol, COUNT(Hugo_Symbol) AS count_Hugo_Symbol
	FROM data_mutations
	GROUP BY Hugo_Symbol) AS avg_table
;

#Identify mutations with mutation count > avg mutation count
  
#Solution 1
SELECT *
FROM (SELECT Hugo_Symbol, COUNT(Hugo_Symbol) AS count_Hugo_Symbol
	FROM data_mutations
	GROUP BY Hugo_Symbol) AS mutation_count_table
WHERE count_Hugo_Symbol > (SELECT AVG(count_Hugo_Symbol)
						FROM (SELECT Hugo_Symbol, COUNT(Hugo_Symbol) AS count_Hugo_Symbol
							FROM data_mutations
							GROUP BY Hugo_Symbol) AS avg_table)
;

#Solution 2
SELECT Hugo_Symbol, COUNT(Hugo_Symbol) as count_Hugo_Symbol
FROM data_mutations
GROUP BY Hugo_Symbol
HAVING count_Hugo_Symbol > (SELECT AVG(count_Hugo_Symbol)
							FROM (SELECT Hugo_Symbol, COUNT(Hugo_Symbol) AS count_Hugo_Symbol
							FROM data_mutations
						GROUP BY Hugo_Symbol) AS avg_table)
;
