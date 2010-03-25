\name{ruinprob.test}
\alias{ruinprob.test}
\title{
}

\description{
}

\usage{
ruinprob.test(x, ruinprob.null, type = c("bootstrap", "normal"), b, paramlist.ruin, bootmethod, ...)
}

\arguments{
    \item{x}{}
    \item{ruinprob.null}{}
    \item{type}{}
    \item{b}{}
    \item{paramlist.ruin}{}
    \item{bootmethod}{}
    \item{\dots}{}
}

\details{
}

\value{
}

\references{
}

\note{
}

\seealso{
}

\examples{
x <- matrix(rexp(100, 1/10), 10)

ruinprob.test(
    x = x, ruinprob.null = 0.15, type = 'bootstrap',
    paramlist.ruin = list(loading = 0.2, reserve = 100, interval = 1),
    paramlist.boot = list(method = "nonp"),
    b = 10
)

ruinprob.test(
    x = x, ruinprob.null = 0.15, type = 'normal',
    paramlist.ruin = list(loading = 0.2, reserve = 100, interval = 1)
)
}

\keyword{}
