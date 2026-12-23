# setup for tests
source("nplyr-reusable.R")

test_that("nest_filter() returns tibble in expected format", {
  
  test_format(
    nest_filter, 
    .data = gm_nest,
    .nest_data = country_data,
    year >= 1965
  )
  
}) 

test_that("nest_filter() returns a nested tibble in expected format", {
  
  x <- nest_filter(gm_nest, country_data, year >= 1965)
  expect_named(x$country_data[[1]], c("country", "year", "lifeExp", "pop", "gdpPercap"))
  expect_equal(x$country_data[[1]]$year[1], 1967)
  
})

test_that("nest_filter() works with multiple cols as expected", {
  
  x <- nest_filter(gm_nest, country_data, year >= 1965, stringr::str_detect(country, "q"))
  expect_named(x$country_data[[1]], c("country", "year", "lifeExp", "pop", "gdpPercap"))
  expect_equal(x$country_data[[1]]$year[1], 1967)
  expect_equal(x$country_data[[1]]$country[1], "Iraq")
  
})

test_that("nest_filter() works with base data.frame objects in a list-column", {
  
  my_tibble <- tibble::tibble(
    id = 1:5,
    location = list(
      data.frame(id = 1, county = "Sussex"),
      data.frame(id = 2, county = "Surrey"),
      data.frame(id = 3, county = "Kent"),
      data.frame(id = 4, county = "Essex"),
      data.frame(id = 5, county = "Sussex")
    )
  )
  
  x <- nest_filter(my_tibble, location, county == "Sussex")
  
  expect_s3_class(x, "tbl_df")
  expect_s3_class(x$location[[1]], "data.frame")
  expect_equal(vapply(x$location, nrow, integer(1)), c(1L, 0L, 0L, 0L, 1L))
  expect_equal(x$location[[1]]$county, "Sussex")
  expect_equal(x$location[[5]]$county, "Sussex")
  
})

test_that("nest_filter() errors on invalid .nest_data columns", {
  
  df_non_list <- tibble::tibble(id = 1:2, location = c("Sussex", "Kent"))
  df_non_df <- tibble::tibble(id = 1:2, location = list(1:2, 3:4))
  
  expect_error(nest_filter(df_non_list, location, county == "Sussex"))
  expect_error(nest_filter(df_non_df, location, county == "Sussex"))
  
})
