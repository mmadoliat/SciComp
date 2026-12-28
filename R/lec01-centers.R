# Lecture 1: nearest center ---------------------------------------------------

#' Assign points to their nearest center
#'
#' Computes the squared Euclidean distance between every row of `X` and every
#' row of `centers`, one center at a time, and returns the position of the
#' smallest distance in each row.
#'
#' @param X Numeric matrix with `n` rows (points) and `p` columns (coordinates).
#' @param centers Numeric matrix with `K` rows (centers) and the same `p`
#'   columns.
#' @return Integer vector of length `n` with labels in `1, ..., K`. If two
#'   centers tie, the one that comes first in `centers` is returned.
#' @examples
#' farms    <- rbind(c(2, 5), c(5, 1))
#' stations <- rbind(A = c(0, 0), B = c(4, 4), C = c(1, 8), D = c(6, 1))
#' nearest_center(farms, stations)
#' rownames(stations)[nearest_center(farms, stations)]
#' @export
nearest_center <- function(X, centers) {
  if (!is.matrix(X) || !is.numeric(X) || !is.matrix(centers) || !is.numeric(centers)) {
    stop("`X` and `centers` must be numeric matrices (one row per point).", call. = FALSE)
  }
  if (ncol(X) != ncol(centers)) {
    stop("`X` and `centers` must have the same number of columns.", call. = FALSE)
  }
  if (nrow(centers) == 0L) stop("Need at least one center.", call. = FALSE)
  if (anyNA(X) || anyNA(centers)) stop("Missing values are not allowed.", call. = FALSE)
  if (nrow(X) == 0L) return(integer(0))
  D <- matrix(0, nrow(X), nrow(centers))
  for (j in seq_len(nrow(centers))) {
    D[, j] <- rowSums(sweep(X, 2, centers[j, ])^2)
  }
  max.col(-D, ties.method = "first")
}
