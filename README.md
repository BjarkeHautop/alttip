

<!-- badges: start -->

[![](https://github.com/bjarkehautop/alttip/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/bjarkehautop/alttip/actions/workflows/R-CMD-check.yaml)
<!-- badges: end -->

# alttip

alttip is a toy R package showcasing
[altdoc](https://altdoc.etiennebacher.com/#/) styled with
[altdown](https://github.com/bjarkehautop/altdown)’s pkgdown theme, with
function hover previews and links from
[reftip](https://github.com/bjarkehautop/reftip).

## Building the site

``` r
source("altdoc/build-site.R")
build_site()
```

A preview can then be viewed using `altdoc::preview_docs()`.
