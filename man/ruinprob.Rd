\name{ruinprob}
\alias{ruinprob}
\title{The probability of ruin in the classical risk process}

\description{
}

\usage{
ruinprob(x, param.list, compmethod = c("dg", "exp"), flmethod = c("nonp", "exp", "lnorm", "custom"), reserve, loading, fl = NA, interval = 0.5, ...)
}

\arguments{
    \item{x}{}
    \item{param.list}{}
    \item{compmethod}{}
    \item{flmethod}{}
    \item{reserve}{}
    \item{loading}{}
    \item{fl}{}
    \item{interval}{}
    \item{\dots}{}
}

\details{
}

\value{
}

\references{
}

\note{
If an option is given both explicitly and as part of the \code{param.list} argument, then the value given
explicitly takes precedence. This way the parameter list, saved as a variable, can be reused, but
modifications of one or more parameter values are still possible.
}

\seealso{
}

\examples{
# Claims have an exponential distribution with mean 10
x <- rexp(10, 0.1)
print(x)

# The estimated probability of ruin
ruinprob(x, reserve = 100, loading = 0.2, interval = 0.25)

# The true probability of ruin of the risk process
ruinprob(10, reserve = 100, loading = 0.2, flmethod = 'exp', compmethod = 'exp')
}

\keyword{math}
