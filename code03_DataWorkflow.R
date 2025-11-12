
transactions <- data.frame (
  Product =  c("Laptop", "Monitor", "Keyboard"),
  Price = c(1200.00, 350.00, 75.00, 1500.00, 25.50, 350.50),
  Quantity = c(2, 5, 10, 1, 20, 3)
)

cat("\nOriginal Transactions\n")
print(transactions)
cat("\n------------------------------------------------------------\n")


write.csv(transactions, "daily_sales.csv", row.names = FALSE)

sales_data <-  read.csv("daily_sales.csv", header = TRUE, stringsAsFactors = FALSE)
sales_data$Total_Value <- sales_data$Price * sales_data$Quantity

cat("\nModified Sales Data\n")
print(sales_data)
cat("\n------------------------------------------------------------\n")

cat("\nReport\n")
total_revenue <- sum(sales_data$Total_Value)
cat(paste("a) Total Revenue (Sum of Total_Value): $", round(total_revenue, 2), "\n", sep=""))

average_quantity <- mean(sales_data$Quantity)
cat(paste("b) Average Quantity Sold (Mean of Quantity): ", round(average_quantity, 2), "\n", sep=""))

transaction_count <- nrow(sales_data)
cat(paste("c) Total Transaction Count (Number of Rows): ", transaction_count, "\n", sep=""))
