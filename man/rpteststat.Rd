\name{rpteststat}
\alias{rpteststat}
\title{
%%  ~~function to do ... ~~
}
\description{
%%  ~~ A concise (1-5 lines) description of what the function does. ~~
}
\usage{
rpteststat(x, x.null, se)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{x}{
%%     ~~Describe \code{x} here~~
}
  \item{x.null}{
%%     ~~Describe \code{x.null} here~~
}
  \item{se}{
%%     ~~Describe \code{se} here~~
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
function(x, x.null, se){
    stopifnot(is.numeric(x), is.numeric(x.null), is.numeric(se), is.vector(x.null))

    if(is.vector(x) && is.vector(se)){
        stopifnot((nc <- length(x)) == length(se))
        nr <- length(x.null)
        Recall(
            x = matrix(x, ncol = nc, nrow = nr, byrow = TRUE),
            x.null = x.null,
            se = matrix(se, ncol = nc, nrow = nr, byrow = TRUE)
        )
    } else {
        stopifnot(is.matrix(x), is.matrix(se), dim(x) == dim(se))
        sweep(x, 1, x.null) / se
    }
  }
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory.
\keyword{ ~kwd1 }
\keyword{ ~kwd2 }% __ONLY ONE__ keyword per line
