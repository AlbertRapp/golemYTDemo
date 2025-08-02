#' generate_fruit_text
#'
#' @param fruit_name A length-one character vector containing your favorite fruit
#'
#' @description Generates the text for the favorite fruit sentence in the UI
#'
#' @return Returns a string
#'
#' @noRd
generate_fruit_text <- function(fruit_name) {
  glue::glue(
    'Your favorite fruit is {fruit_name}'
  )
}
