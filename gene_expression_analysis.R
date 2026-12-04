
# Gene Expression Analysis
# Beginner bioinformatics portfolio project
# NOTE: These are simulated practice values, not real patient data.

gene_data <- data.frame(
  Gene = c("BRCA1", "TP53", "EGFR", "MYC", "BAX"),
  Normal = c(12, 20, 8, 15, 10),
  Disease = c(18, 12, 25, 30, 16)
)

# Calculate expression difference
gene_data$Difference <- gene_data$Disease - gene_data$Normal

# Display results
print(gene_data)

# Prepare data for the grouped bar graph
expression_matrix <- rbind(
  Normal = gene_data$Normal,
  Disease = gene_data$Disease
)

# Save the graph
png("gene_expression_comparison.png",
    width = 1200,
    height = 800,
    res = 150)

barplot(
  expression_matrix,
  beside = TRUE,
  col = c("skyblue", "salmon"),
  names.arg = gene_data$Gene,
  main = "Normal vs Disease Gene Expression",
  xlab = "Genes",
  ylab = "Simulated Expression Value",
  ylim = c(0, 35)
)

legend(
  "topleft",
  legend = c("Normal", "Disease"),
  fill = c("skyblue", "salmon")
)

dev.off()

# Save the data table as a CSV file
write.csv(gene_data, "gene_expression_data.csv", row.names = FALSE)
