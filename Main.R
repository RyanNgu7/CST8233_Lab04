taylor_series_exp = function(x, num_terms) {
  # Invalid parameter checking
  if (num_terms > 100) {
    print("Number of terms cannot exceed 100.")
    return
  } else if (num_terms < 1) {
    print("Number of terms must be greater than 0.")
    return
  }
  
  # True value
  true_result = 1 / x
  
  # Numerical value
  numerical_result = 0
  for (n in 0:num_terms) {
    numerical_result = numerical_result + ((-1)^n * (x-1)^n)
  }
  
  # Absolute error
  absolute_error = abs(true_result - numerical_result)
  
  # Relative error
  relative_error = absolute_error / true_result
  
  # Display results
  cat("x value: ", x, "\n")
  cat("n value: ", num_terms, "\n\n")
  cat("True value: ", true_result, "\n")
  cat("Approximate value: ", numerical_result, "\n")
  cat("Absolute error: ", absolute_error, "\n")
  cat("Relative error: ", relative_error, "\n")
}

# Part B
taylor_series_exp(0.1, 10)
taylor_series_exp(0.1, 100)

taylor_series_exp(1.75, 10)
taylor_series_exp(1.75, 100)

taylor_series_exp(2.1, 10)
taylor_series_exp(2.1, 100)

taylor_series_exp(3.3, 10)
taylor_series_exp(3.3, 100)
taylor_series_exp(3.3, 99)

