\name{pvaldistance}
\alias{pvaldistance}
\title{Distance measures of empirical probability functions}

\description{
This function provides a framework to evaluate various measures of distance between an empirical distribution
(induced by the dataset provided) and a theoretical probability distribution.
}

\usage{
pvaldistance(x, method = c("ks", "cvm"), dist.to = c("uniform"))
}

\arguments{
    \item{x}{A numerical vector observations of a random variable}
    \item{method}{A character string determining the measure of distance}
    \item{dist.to}{A character string determining the (theoretical) probability distribution that is used as a
    reference distribution.}
}

\details{
\code{method = "ks"} gives the Kolmogorov-Smirnov distance.

\code{method = "cvm"} gives the Cram\'er-von-Mises distance.
}

\value{
A positive real number giving the distance measure.
}

\references{
}

\note{
At the moment, \code{dist.to = "uniform"} (i.e., the uniform distribution on the unit interval) is the only
valid option for the theoretical distribution, and hence the members of \code{x} have to lie in the unit
interval, too.
}

\seealso{
}

\examples{
}

\keyword{math}
