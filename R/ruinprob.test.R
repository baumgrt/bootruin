ruinprob.test <- function(x, ruinprob.null, type = c("bootstrap", "normal"), b, paramlist.ruin, bootmethod, ...){
    addargs <- list(...)

    type <- match.arg(type)
    jackint <- paramlist.ruin$interval * 4

    dataname <- deparse(substitute(x))
    x <- rpdataconv(x)
    rp <- ruinprob(x = x, param.list = paramlist.ruin, ...)
    rp.se <- rpjack(x = x, param.list = paramlist.ruin, interval = jackint, ...)
    teststat <- rpteststat(rp, ruinprob.null, rp.se)

    if(type == "bootstrap"){
        x.boot <- rpdataboot(x = x, b = b, method = ifelse(missing("bootmethod"), "nonp", bootmethod))
        rp.boot <- ruinprob(x = x.boot, param.list = paramlist.ruin, ...)
        rp.boot.se <- rpjack(x = x.boot, param.list = paramlist.ruin, interval = jackint)
        teststat.boot <- rpteststat(rp.boot, rp, rp.boot.se)
    }

    structure(
        list(
            statistic = structure(teststat, names = "T"),
            parameter = unlist(paramlist.ruin),
            p.value = switch(type,
                normal = rppvalue(teststat, "normal"),
                bootstrap = rppvalue(teststat, "bootstrap", teststat.boot)
            ),
            estimate = structure(rp, names = "probability of ruin"),
            null.value = structure(ruinprob.null, names = "probability of ruin"),
            alternative = "less",
            method = paste("A test for the probability of ruin using", type, "approximation."),
            data.name = dataname
        ),
        class = "htest"
    )
}
