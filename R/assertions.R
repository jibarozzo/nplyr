# common assertions ------------------------------------------------------------
check_nest_data <- function(.data, .nest_data) {
  
  # check that .data is not rowwise
  assertthat::assert_that(
    !"rowwise_df" %in% class(.data),
    msg = paste0("argument `.data` must not be a rowwise dataframe.\n",
                 "try calling `dplyr::ungroup()`")
  )
  
  x <- dplyr::pull(.data, {{ .nest_data }})
  
  if (!missing(x)) {
    
    assert_nest_df(x)
    
  } else {
    
    rlang::abort("argument \".nest_data\" is missing, with no default")
    
  }
  
}

assert_nest_df <- function(x) {
  
  assertthat::assert_that(
    "list" %in% class(x),
    msg = "argument `.nest_data` must be of class \"list\"."
  )
  
  assertthat::assert_that(
    any(c("grouped_df", "tbl_df", "tbl", "data.frame") %in% class(x[1][[1]])),
    msg = "argument `.nest_data` must be of class \"grouped_df\", \"tbl_df\", \"tbl\", \"data.frame\"."
  )
  
}

