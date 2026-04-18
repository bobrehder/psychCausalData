#' @export
aggr.dataset.over.type <- function (dataset, betw.factors=NULL) {
  aggr.data = function (type.col) {
    plyr::ddply (dataset, c ('s', 'task', type.col, betw.factors), \(dataset.s1) {
      out = c (y=mean (dataset.s1$y))
      if (!is.null (dataset.s1$rt))
        out = c (out, rt=mean (dataset.s1$rt))
      out
    })
  }
  if (!is.null (dataset$aggr.type)) {
    dataset = aggr.data ('aggr.type')
    dataset$type = dataset$aggr.type
    dataset$aggr.type = NULL
  }
  else {
    stopifnot ('type' %in% names (dataset))
    dataset = aggr.data ('type')
  }
  dataset
}

#' @export
aggregate.dataset.over.subjects = function (dataset) {
  stopifnot ('Dataset cannot be aggregated by type: Missing aggr.type column'=!is.null (dataset$s))
  plyr::ddply (dataset, c ('task','type'), \(dataset1) {
    out = c (y=mean (dataset1$y))
    if (!is.null (dataset1$rt))
      out = c (out, rt=mean (dataset1$rt))
    out
  })
}

