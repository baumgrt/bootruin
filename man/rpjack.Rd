\name{rpjack}
\alias{rpjack}
\title{
%%  ~~function to do ... ~~
}
\description{
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}
\usage{
rpjack(x, ...)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{x}{
%%     ~~Describe \code{x} here~~
}
  \item{\dots}{
%%     ~~Describe \code{\dots} here~~
}
}
\details{
%%  ~~ If necessary, more details than the description above ~~
}
\value{
%%  ~Describe the value returned
%%  If it is a LIST, use
%%  \item{comp1 }{Description of 'comp1'}
%%  \item{comp2 }{Description of 'comp2'}
%% ...
}
\references{
%% ~put references to the literature/web site here ~
}
\author{
%%  ~~who you are~~
}
\note{
%%  ~~further notes~~
}

%% ~Make other sections like Warning with \section{Warning }{....} ~

\seealso{
%% ~~objects to See Also as \code{\link{help}}, ~~~
}
\examples{
##---- Should be DIRECTLY executable !! ----
##-- ==>  Define data, use random,
##--	or do  help(data=index)  for the standard data sets.

## The function is currently defined as
function(x, ...){
    stopifnot(is.numeric(x))

    if(is.array(x)){
        return(apply(x, 2:length(dim(x)), rpjack, ...))
    } else {
        x <- as.vector(x)
        bad <- is.na(x) | is.nan(x) | is.infinite(x)
        x <- x[!bad]
        num <- length(x)
        X <- matrix(
            rep(x, num)[-(num*(0:(num - 1)) + 1:num)],
            ncol = num,
            nrow = num - 1,
            byrow = FALSE
        )
        return(sd(ruinprob(x = X, ...)) * (num - 1) / sqrt(num))
    }
  }
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
\keyword{ ~kwd1 }
\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
