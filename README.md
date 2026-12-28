# SciComp

<!-- badges: start -->
[![R-CMD-check](https://github.com/mmadoliat/SciComp/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/mmadoliat/SciComp/actions/workflows/R-CMD-check.yaml)
<!-- badges: end -->

Teaching implementations of the algorithms in [MSSC 6000 Scientific Computing](https://mmadoliat.github.io/scicomp-s27/) at Marquette University, Spring 2027. The package grows during the semester: version 0.0.*N* contains everything up to Lecture *N*.

## Installation

```r
# install.packages("remotes")
remotes::install_github("mmadoliat/SciComp")
```

## Functions so far

| Lecture | Topic | Functions |
|:-:|:--|:--|
| 1 | Scientific computing with R | `nearest_center()` |

The code favors clarity over speed. For real work, use the established packages; for learning how the algorithms work, read `R/` and `tests/`.

## Contributing

Students of the course are welcome to improve the package through pull requests: a clearer error message, a missing test, a better example, or a faster implementation. Please run `devtools::document()`, `devtools::test()` and `devtools::check()` first, and add a line to `NEWS.md`.
