
# EXERCISE 1: Data Structures and Aggregation
# Create a vector named sales_data containing the following values: 150, 200, 120, 310, 80.
# Use a built-in R function to calculate the mean of sales_data.
# Use the length() function to find the count (number of sales).

sales_data <- c(150, 200, 120, 310, 80)
mean(sales_data)
length(sales_data)

#-----------------------------------------------------------------

# EXERCISE 2: Control Flow (if/else)
# Assign a variable named score the value of 85.
# Write an if-else structure to print the following based on the value of score:
# If score is greater than 90, print "Excellent".
# If score is between 70 and 90 (inclusive), print "Pass".
# Otherwise, print "Needs Improvement".

score <- 85

if (score > 90) {
  print("Excellent")
} else if (score >= 70 && score <= 90) {
  print("Pass")
} else {
  print("Needs Improvement")
}

#-----------------------------------------------------------------

# EXERCISE 3: Data Frame and Accessing Data
# Create a data frame named employees with three columns:
#   ID (Vector: 101, 102, 103)
#   Name (Vector: "Alice", "Bob", "Charlie")
#   Dept (Vector: "HR", "IT", "HR")
# Using the $ operator, print only the Name column.
# Print the data for the second employee (i.e., the second row) using numerical indexing [row, col].

ID <- c(101, 102, 103)
Name <- c("Alice", "Bob", "Charlie")
Dept <- c("HR", "IT", "HR")

employees <- data.frame(ID, Name, Dept)

employees$Name
employees[2, 1:3]

#-----------------------------------------------------------------

# EXERCISE 4: Control Flow (for Loop)
# Create a vector named numbers from 1 to 10 using the colon operator (:).
# Write a for loop that iterates through the numbers vector.
# Inside the loop, use the modulus operator (%%) and an if statement to print only the even numbers (numbers divisible by 2 with a remainder of 0).

numbers <- c(1:10)
for (numbers in 1:10) {
  if (numbers%%2 == 0){
    print(numbers)
  }
}

#-----------------------------------------------------------------


# Challenge 5: Reading/Writing Simulation
# Simulate reading a file: Create a small data frame named temp_data that has two columns: Fruit and Quantity.
#   Fruit: "Apple", "Banana"
#   Quantity: 5, 12
# Simulate writing a file: Use the write.csv() function to save temp_data to a file named "inventory.csv". (Remember to use row.names = FALSE).
# Bonus: Simulate reading it back in using read.csv() and store it in a new variable named reloaded_data.

Fruit <- c("Apple","Banana")
Quantity <- c(5,12)

temp_data <- data.frame(Fruit,Quantity)

write.csv(temp_data, "inventory.csv", row.names = FALSE)

reloaded_data <- read.csv("inventory.csv", header = TRUE, stringsAsFactors = FALSE)



