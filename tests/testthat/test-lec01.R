nearest_loop <- function(X, centers) {
  apply(X, 1, function(x) which.min(apply(centers, 1, function(m) sum((x - m)^2))))
}

test_that("nearest_center reproduces the hand-computed example", {
  stations <- rbind(c(0, 0), c(4, 4), c(1, 8))
  expect_equal(nearest_center(rbind(c(2, 5)), stations), 2L)
  expect_equal(nearest_center(rbind(c(5, 1)), rbind(stations, c(6, 1))), 4L)   # recycling trap
})

test_that("nearest_center matches a transparent double loop", {
  set.seed(1)
  for (i in 1:60) {
    n <- sample(1:15, 1); K <- sample(1:6, 1); p <- sample(1:4, 1)
    X   <- matrix(rnorm(n * p), n)
    ctr <- matrix(rnorm(K * p), K)
    expect_equal(nearest_center(X, ctr), nearest_loop(X, ctr))
  }
})

test_that("ties go to the first center and a center is nearest to itself", {
  expect_equal(nearest_center(matrix(0), rbind(-1, 1)), 1L)
  set.seed(2)
  ctr <- matrix(rnorm(12), 4)
  expect_equal(nearest_center(ctr, ctr), 1:4)
  expect_length(nearest_center(matrix(0, 0, 3), ctr), 0)
})

test_that("nearest_center rejects unusable input", {
  expect_error(nearest_center(1:2, matrix(1:4, 2)), "numeric matrices")
  expect_error(nearest_center(matrix(1:4, 2), matrix(1:6, 2)), "same number of columns")
  expect_error(nearest_center(matrix(c(1, NA), 1), matrix(1:4, 2)), "Missing")
})
