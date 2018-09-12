
## Functions 

Before proceeding how to plot functions in R, we will briefly show how to define functions.

Functions in R are defined with `function()`:


```R
calcSquare <- function(x){x^2}
```

which defines $\  f(x) = x^2 $


```R
calcSquare(-3)
```


9


To define multivariate functions you can simply add a second parameter:


```R
exponentialFunc <- function(x,y){1-exp(-x*y)}
```

which defines $\ f(x) = 1-e^{-xy}$


```R
exponentialFunc(0.5,2)
```


0.632120558828558


There are sometimes when you need to write more than one lines to define a function. For example if you want to define 
$$f(x,\lambda) = \begin{cases}
1-e^{-\lambda x} & x \geq 0, \\
0 & x < 0.
\end{cases}$$
you may choose to write a more readable code by:


```R
exponentialDist <- function(x,lambda){
    if(x>=0) {output <- 1-exp(-x*lambda)} else {output <- 0}
    return(output)
}
```

Notice that to emphasize our output we used `return()` function. However you can just write your output at the last line of your code instead which will function as the same:


```R
exponentialDist <- function(x,lambda){
    if(x>=0) {output <- 1-exp(-x*lambda)} else {output <- 0}
    output
}
```


```R
exponentialDist(.6,2)
```


0.698805788087798



```R
exponentialDist(-.6,2)
```


0


# Plotting in R

R has several plotting functions serving your needs. We will start with showing how to use `plot()`: 


```R
x <- 1:10
y <- x^2
head(x)
head(y)
```


<ol class=list-inline>
	<li>1</li>
	<li>2</li>
	<li>3</li>
	<li>4</li>
	<li>5</li>
	<li>6</li>
</ol>




<ol class=list-inline>
	<li>1</li>
	<li>4</li>
	<li>9</li>
	<li>16</li>
	<li>25</li>
	<li>36</li>
</ol>




```R
options(repr.plot.width=4, repr.plot.height=4) # don't use in your code! It is for only presentation!
plot(x,y)
```


![png](Plotting%20Functions_files/Plotting%20Functions_18_0.png)



```R
x <- seq(-3,3,.2)
y <- x^3
plot(x,y)
```


![png](Plotting%20Functions_files/Plotting%20Functions_19_0.png)


You can add additional parameters to have better plots. For example


```R
x <- seq(-3,3,.2)
y <- x^3
plot(x,y,type='l') # for line plots
```


![png](Plotting%20Functions_files/Plotting%20Functions_21_0.png)



```R
x <- seq(-3,3,.2)
y <- log(x)
plot(x,y,type='l',col='blue') 
```

    Warning message in log(x):
    “NaNs produced”


![png](Plotting%20Functions_files/Plotting%20Functions_22_1.png)


Notice that we have a warning message "NaNs produced" because `x` has values that are not in the domain:


```R
cbind(x,y)
```


<table>
<thead><tr><th scope=col>x</th><th scope=col>y</th></tr></thead>
<tbody>
	<tr><td>-3.0      </td><td>       NaN</td></tr>
	<tr><td>-2.8      </td><td>       NaN</td></tr>
	<tr><td>-2.6      </td><td>       NaN</td></tr>
	<tr><td>-2.4      </td><td>       NaN</td></tr>
	<tr><td>-2.2      </td><td>       NaN</td></tr>
	<tr><td>-2.0      </td><td>       NaN</td></tr>
	<tr><td>-1.8      </td><td>       NaN</td></tr>
	<tr><td>-1.6      </td><td>       NaN</td></tr>
	<tr><td>-1.4      </td><td>       NaN</td></tr>
	<tr><td>-1.2      </td><td>       NaN</td></tr>
	<tr><td>-1.0      </td><td>       NaN</td></tr>
	<tr><td>-0.8      </td><td>       NaN</td></tr>
	<tr><td>-0.6      </td><td>       NaN</td></tr>
	<tr><td>-0.4      </td><td>       NaN</td></tr>
	<tr><td>-0.2      </td><td>       NaN</td></tr>
	<tr><td> 0.0      </td><td>      -Inf</td></tr>
	<tr><td> 0.2      </td><td>-1.6094379</td></tr>
	<tr><td> 0.4      </td><td>-0.9162907</td></tr>
	<tr><td> 0.6      </td><td>-0.5108256</td></tr>
	<tr><td> 0.8      </td><td>-0.2231436</td></tr>
	<tr><td> 1.0      </td><td> 0.0000000</td></tr>
	<tr><td> 1.2      </td><td> 0.1823216</td></tr>
	<tr><td> 1.4      </td><td> 0.3364722</td></tr>
	<tr><td> 1.6      </td><td> 0.4700036</td></tr>
	<tr><td> 1.8      </td><td> 0.5877867</td></tr>
	<tr><td> 2.0      </td><td> 0.6931472</td></tr>
	<tr><td> 2.2      </td><td> 0.7884574</td></tr>
	<tr><td> 2.4      </td><td> 0.8754687</td></tr>
	<tr><td> 2.6      </td><td> 0.9555114</td></tr>
	<tr><td> 2.8      </td><td> 1.0296194</td></tr>
	<tr><td> 3.0      </td><td> 1.0986123</td></tr>
</tbody>
</table>




```R
x <- seq(-2*pi,2*pi,.2)
y <- sin(x)
plot(x,y,col='blue',pch=20) # for line plots
```


![png](Plotting%20Functions_files/Plotting%20Functions_25_0.png)


### R friendly notation 

However an R friendly way to plot functions is to use y~x notation which is the same notation for regressions, trees, SVM and various others (if you want to focus on statistics, data science and machine learning in future you will have to know). This way of plotting is much easier with a data.frame:


```R
x <- seq(-2*pi,2*pi,.2)
y <- sin(x)
dat <- data.frame(x,y)

plot(y ~ x,data=dat, type='l')
```


![png](Plotting%20Functions_files/Plotting%20Functions_27_0.png)


### Adding titles and lines 


```R
x <- seq(-2*pi,2*pi,.2)
y <- sin(x)
dat <- data.frame(x,y)

plot(y ~ x,data=dat, type='l')
title("Plot for y = sin(x)")
```


![png](Plotting%20Functions_files/Plotting%20Functions_29_0.png)



```R
x <- seq(-2*pi,2*pi,.2)
y <- sin(x)
dat <- data.frame(x,y)

plot(y ~ x,data=dat, type='l')
title("Plot for y = sin(x)")
abline(h=0, col='blue')
```


![png](Plotting%20Functions_files/Plotting%20Functions_30_0.png)



```R
x <- seq(-2*pi,2*pi,.2)
y <- sin(x)
dat <- data.frame(x,y)

plot(y ~ x,data=dat, type='l')
title("Plot for y = sin(x)")
abline(v=0, col='blue')
```


![png](Plotting%20Functions_files/Plotting%20Functions_31_0.png)



```R
x <- seq(-2*pi,2*pi,.2)
y <- sin(x)
dat <- data.frame(x,y)

plot(y ~ x,data=dat, type='l')
title("Plot for y = sin(x)")
abline(v=3,h=0, col='blue')
```


![png](Plotting%20Functions_files/Plotting%20Functions_32_0.png)



```R
x <- seq(-2,2,.01)
y <- x^2/4
dat <- data.frame(x,y)

plot(y ~ x,data=dat, type='l')
title("Plot for y = sqrt(|x|)")
abline(a=0,b=1, col='blue') # add x=y line
```


![png](Plotting%20Functions_files/Plotting%20Functions_33_0.png)



```R
x <- seq(-2,2,.01)
y <- x^2/4
dat <- data.frame(x,y)

plot(y ~ x,data=dat, type='l')
title("Plot for y = sqrt(|x|)")
abline(a=0,b=1, col='blue', lty=2) # lty=2 for dashed
```


![png](Plotting%20Functions_files/Plotting%20Functions_34_0.png)


### Shading Area
To shade area we simply add a polygonial shape to the region. For example if we are to plot the region $y\geq -x-1$, then,


```R
# y = -x - 1
y <- seq(-3,3,.1)
x <- y - 1
plot(x,y,type='l')
```


![png](Plotting%20Functions_files/Plotting%20Functions_36_0.png)



```R
# y >= -x - 1
y <- seq(-3,3,.1)
x <- y - 1
plot(x,y,type='l')

shadx <- c(2,x) # can read from 2 to all x's
shady <- c(-3,y) # can read from -3 to all y's
polygon(cordx,cordy,col='gray')
```


![png](Plotting%20Functions_files/Plotting%20Functions_37_0.png)


In cases you want to specify $y\geq -x - 1$ but not $x=1$, you can add dashed line for $x=1$ by


```R
# y >= -x - 1
y <- seq(-3,3,.1)
x <- y - 1
plot(x,y,type='l')

shadx <- c(2,x) # can read from 2 to all x's
shady <- c(-3,y) # can read from -3 to all y's
polygon(cordx,cordy,col='gray')
abline(v=1,col='blue',lty=2) # lty=2 for dashed 
```


![png](Plotting%20Functions_files/Plotting%20Functions_39_0.png)


## ggplot2

ggplot2 is a plotting library that gives a fairy touch to R. It is maybe the second best thing happened to R after the release of RStudio.

ggplot follows a similar logic with plot, you first plot, then add titles, lines and any other format; but here we use '+' to add layers instead of just passing to a new line. To begin with, we will again plot simple functions as we did above.


```R
library('ggplot2')
```

In ggplot, we add layers one by one. First we create an empty layer then add points, lines, etc one by one:


```R
x <- 1:10
y <- x^2
dat <- data.frame(x,y)

g <- ggplot(dat,aes(x,y))
g
```




![png](Plotting%20Functions_files/Plotting%20Functions_43_1.png)



```R
g <- g + geom_point()
g
```




![png](Plotting%20Functions_files/Plotting%20Functions_44_1.png)



```R
g <- g + ggtitle("f(x) = x^2")
g
```




![png](Plotting%20Functions_files/Plotting%20Functions_45_1.png)


Or you can simply add in a line:


```R
g <- ggplot(dat,aes(x,y)) + geom_point() + ggtitle("f(x) = x^2")
g
```




![png](Plotting%20Functions_files/Plotting%20Functions_47_1.png)


Instead of specifying lines in the main plotting function, we will add geom_lines() by:


```R
x <- seq(-3,3,.2)
y <- x^3
plot(x,y)
```


```R
x   <- seq(-3,3,.2)
y   <- x^3
dat <- data.frame(x,y) 
g <- ggplot(dat,aes(x,y)) + geom_line() + ggtitle("f(x) = x^3")
g
```




![png](Plotting%20Functions_files/Plotting%20Functions_50_1.png)



```R
x   <- seq(-3,3,.2)
y   <- log(x)
dat <- data.frame(x,y) 
g <- ggplot(dat,aes(x,y)) + geom_line(colour='blue') + ggtitle("f(x) = log(x)")
g
```

    Warning message in log(x):
    “NaNs produced”Warning message:
    “Removed 15 rows containing missing values (geom_path).”




![png](Plotting%20Functions_files/Plotting%20Functions_51_2.png)


Notice that we have a warning message "NaNs produced" because `x` has values that are not in the domain.


```R
x   <- seq(-2*pi,2*pi,.2)
y   <- sin(x)
dat <- data.frame(x,y)

ggplot(dat, aes(x,y)) + geom_line(colour='red') + ggtitle('f(x) = sin(x)')
```




![png](Plotting%20Functions_files/Plotting%20Functions_53_1.png)


### Adding titles and lines 


```R
x   <- seq(-2*pi,2*pi,.2)
y   <- sin(x)
dat <- data.frame(x,y)

ggplot(dat, aes(x,y)) + geom_line() + geom_vline(xintercept = 4, colour='blue')+ ggtitle('f(x) = sin(x)')
```




![png](Plotting%20Functions_files/Plotting%20Functions_55_1.png)



```R
x   <- seq(-2*pi,2*pi,.2)
y   <- sin(x)
dat <- data.frame(x,y)

ggplot(dat, aes(x,y)) + geom_line() + geom_hline(yintercept = 0, colour='red')+ ggtitle('f(x) = sin(x)')
```




![png](Plotting%20Functions_files/Plotting%20Functions_56_1.png)



```R
x   <- seq(-2*pi,2*pi,.2)
y   <- sin(x)
dat <- data.frame(x,y)

ggplot(dat, aes(x,y)) + geom_line() + geom_vline(xintercept = 3, colour='blue') + 
geom_hline(yintercept = 0, colour='red')+ ggtitle('f(x) = sin(x)')
```




![png](Plotting%20Functions_files/Plotting%20Functions_57_1.png)



```R
x <- seq(-2,2,.01)
y <- x^2/4
dat <- data.frame(x,y)

ggplot(dat, aes(x,y)) + geom_line() + geom_abline(slope = 1, intercept = 0, colour='blue') + ggtitle('f(x) = sin(x)')
```




![png](Plotting%20Functions_files/Plotting%20Functions_58_1.png)



```R
x <- seq(-2,2,.01)
y <- x^2/4
dat <- data.frame(x,y)

ggplot(dat, aes(x,y)) + geom_line() + geom_abline(slope = 1, intercept = 0, colour='blue',linetype='dashed') + ggtitle('f(x) = sin(x)')
```




![png](Plotting%20Functions_files/Plotting%20Functions_59_1.png)


### Shading Area
As for default plot of R, we add a polygonial shape to the region. For example if we are to plot the region $y\geq -x-1$, then,


```R
y   <- seq(-2,2,.01)
x   <- y - 1
dat <- data.frame(x,y)

ggplot(dat, aes(x,y)) + geom_line()
```




![png](Plotting%20Functions_files/Plotting%20Functions_61_1.png)



```R
# y >= -x - 1
y <- seq(-3,3,.1)
x <- y - 1

y   <- seq(-2,2,.01)
x   <- y - 1
dat <- data.frame(x,y)

ggplot(dat, aes(x,y)) + geom_line() +  geom_ribbon(aes(ymin = -2, ymax = y), fill = "blue", alpha = .5)
```




![png](Plotting%20Functions_files/Plotting%20Functions_62_1.png)


In cases you want to specify $y\geq -x - 1$ but not $x=1$, you can add dashed line for $x=1$ as follows:


```R
# y >= -x - 1
y <- seq(-3,3,.1)
x <- y - 1
dat <- data.frame(x,y)

shadx <- c(2,x) # can read from 2 to all x's
shady <- c(-3,y) # can read from -3 to all y's

ggplot(dat, aes(x,y)) + geom_line() +  geom_ribbon(aes(ymin = -3, ymax = y), fill = "blue", alpha = .5) +
 geom_vline(xintercept = 1, colour='red') # + xlim(c(-5,5))
```




![png](Plotting%20Functions_files/Plotting%20Functions_64_1.png)


## Bonus - Batman Function
Yes! Batman function.

__Source:__ Peter von Rohr, https://charlotte-ngs.github.io/BatmanPlot/BatmanPlotPost.html


```R
library("ggplot2")


sc <- function(x) sqrt(1-x^2)                                # semicircle
el <- function(x) 3*sc(abs(x)/7)                             # ellipse
nl <- function(x) (-1) * el(x)                               # negative of el 
sh <- function(x) 4.2 - .5*abs(x) -2.8*sc(.5*abs(x) -.5)     # shoulders
bf <- function(x) sc(abs(2 - abs(x)) - 1) - x^2/11 + .5*abs(x) -3      # bottom
cr  <- data.frame(x = c(0, .5, .8, 1), y = c(1.7, 1.7, 2.6, .9))   # cowl right
cl  <- data.frame(x = -cr$x, y = cr$y)                             # cowl left

plot_create <- function(fun, xmin, xmax){
  rp <- ggplot2::stat_function(fun = fun, xlim = c(xmin,xmax))
  lp <- ggplot2::stat_function(fun = fun, xlim = c(-xmax, -xmin))
  result_plot <- list(left_plot = lp, right_plot = rp)
  return(result_plot)
}

plot_result <- ggplot(data.frame(x = c(-7,7), y=c(-3,3)), aes(x,y))

upper_wing_plot <- plot_create(fun = el, xmin = 3, xmax = 7)
### # lower part of wing
lower_wing_plot <- plot_create(fun = nl, xmin = 4, xmax = 7)
plot_result <- plot_result + upper_wing_plot$left_plot + upper_wing_plot$right_plot +
  lower_wing_plot$left_plot + lower_wing_plot$right_plot
# print(plot_result)

sh_plot <- plot_create(fun = sh, xmin = 1, xmax = 3)
plot_result <- plot_result + sh_plot$left_plot + sh_plot$right_plot
# print(plot_result)

### # bottom
bt_plot <- plot_create(fun = bf, xmin = 0, xmax = 4)
plot_result <- plot_result + bt_plot$left_plot + bt_plot$right_plot
# print(plot_result)

plot_result <- plot_result + geom_path(data = cr)
plot_result <- plot_result + geom_path(data = cl)
print(plot_result)

```


![png](Plotting%20Functions_files/Plotting%20Functions_66_0.png)

