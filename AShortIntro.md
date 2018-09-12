
# Variables in R
There is a wide range of variables in R but just few of them are essential for our course to know while the rest may be important due to the content of your work. We will be focusing on numeric, character, matrix, array and dataframe and meanwhile we will be introducing some useful functions.

### Before we begin 

There are syntatic notes that we must know. 

In R, you can use `=` or `<-` to define a variable as we will see below. They function the same but for being more R style cool guy programmer we will be using `<-`. But more importantly it is the only syntax you can see on the net. On the other hand `->` is also available to assign the left hand side to right but is not used.

Other notes:
* `x == y`: logical statement for x is y
* `x > y` : logical statement for x is greater than y
* `x < y` : logical statement for x is less than  y
* `x >= y`: logical statement for x is greater than or equal to y
* `x <= y`: logical statement for x is less than or equal to y
* `x != y`: logical statement for x is not equal to y 

## Numeric
The numeric class covers both scalars and vectors, so we will mean no difference between the two:


```R
x <- 5
class(x)
```


'numeric'



```R
x <- c(1,4,6)
class(x) # Vectors are all multivariate numeric
```


'numeric'


There are three ways to define a vector:
* `c()`: creates custom vector
* m:n : creates a sequence from `m` to `n`
* `seq()`: creates a sequence that allows for more flexibility


```R
x <- 1:10
x
```


<ol class=list-inline>
	<li>1</li>
	<li>2</li>
	<li>3</li>
	<li>4</li>
	<li>5</li>
	<li>6</li>
	<li>7</li>
	<li>8</li>
	<li>9</li>
	<li>10</li>
</ol>




```R
x <- 10:1
x
```


<ol class=list-inline>
	<li>10</li>
	<li>9</li>
	<li>8</li>
	<li>7</li>
	<li>6</li>
	<li>5</li>
	<li>4</li>
	<li>3</li>
	<li>2</li>
	<li>1</li>
</ol>




```R
x <- seq(1,10)
x
```


<ol class=list-inline>
	<li>1</li>
	<li>2</li>
	<li>3</li>
	<li>4</li>
	<li>5</li>
	<li>6</li>
	<li>7</li>
	<li>8</li>
	<li>9</li>
	<li>10</li>
</ol>




```R
x <- seq(1,10,3)
x
```


<ol class=list-inline>
	<li>1</li>
	<li>4</li>
	<li>7</li>
	<li>10</li>
</ol>




```R
x <- seq(10,1,-2)
x
```


<ol class=list-inline>
	<li>10</li>
	<li>8</li>
	<li>6</li>
	<li>4</li>
	<li>2</li>
</ol>




```R
sample(1:10) # shuffles the vector 1:10
# or just sample(10)
sample(12:21)
```


<ol class=list-inline>
	<li>8</li>
	<li>7</li>
	<li>5</li>
	<li>10</li>
	<li>1</li>
	<li>6</li>
	<li>9</li>
	<li>4</li>
	<li>2</li>
	<li>3</li>
</ol>




<ol class=list-inline>
	<li>21</li>
	<li>16</li>
	<li>17</li>
	<li>13</li>
	<li>14</li>
	<li>20</li>
	<li>19</li>
	<li>18</li>
	<li>12</li>
	<li>15</li>
</ol>



### Indice Operations


```R
x <- seq(1,20,2)
x[c(1,6,2)] # returns 1st, 6th and 2nd elements of vector x
x[c(1,2,6)] # returns 1st, 2nd and 6th elements of vector x
```


<ol class=list-inline>
	<li>1</li>
	<li>11</li>
	<li>3</li>
</ol>




<ol class=list-inline>
	<li>1</li>
	<li>3</li>
	<li>11</li>
</ol>




```R
# Alternatively you can use logical operators for indexing. This returns the elements that meets the criterion.
ind <- x < 10
ind
x[ind]
```


<ol class=list-inline>
	<li>TRUE</li>
	<li>TRUE</li>
	<li>TRUE</li>
	<li>TRUE</li>
	<li>TRUE</li>
	<li>FALSE</li>
	<li>FALSE</li>
	<li>FALSE</li>
	<li>FALSE</li>
	<li>FALSE</li>
</ol>




<ol class=list-inline>
	<li>1</li>
	<li>3</li>
	<li>5</li>
	<li>7</li>
	<li>9</li>
</ol>




```R
# Or just
x[x < 10]
```


<ol class=list-inline>
	<li>1</li>
	<li>3</li>
	<li>5</li>
	<li>7</li>
	<li>9</li>
</ol>




```R
### Inspecting a variable
x <- sample(25)
x
head(x) # returns the first 6 elements of x
tail(x) # returns the last 6 elements of x
head(x,10) # returns the first 10 elements of x
tail(x,10) # returns the last 10 elements of x
```


<ol class=list-inline>
	<li>19</li>
	<li>22</li>
	<li>20</li>
	<li>17</li>
	<li>1</li>
	<li>5</li>
	<li>12</li>
	<li>11</li>
	<li>24</li>
	<li>18</li>
	<li>2</li>
	<li>21</li>
	<li>4</li>
	<li>6</li>
	<li>25</li>
	<li>13</li>
	<li>14</li>
	<li>9</li>
	<li>23</li>
	<li>10</li>
	<li>16</li>
	<li>8</li>
	<li>7</li>
	<li>3</li>
	<li>15</li>
</ol>




<ol class=list-inline>
	<li>19</li>
	<li>22</li>
	<li>20</li>
	<li>17</li>
	<li>1</li>
	<li>5</li>
</ol>




<ol class=list-inline>
	<li>10</li>
	<li>16</li>
	<li>8</li>
	<li>7</li>
	<li>3</li>
	<li>15</li>
</ol>




<ol class=list-inline>
	<li>19</li>
	<li>22</li>
	<li>20</li>
	<li>17</li>
	<li>1</li>
	<li>5</li>
	<li>12</li>
	<li>11</li>
	<li>24</li>
	<li>18</li>
</ol>




<ol class=list-inline>
	<li>13</li>
	<li>14</li>
	<li>9</li>
	<li>23</li>
	<li>10</li>
	<li>16</li>
	<li>8</li>
	<li>7</li>
	<li>3</li>
	<li>15</li>
</ol>



### Sums, multiplications, subtractions, divisions
Contrary to other programming languages, R does elementwise operation by default. For example in other languages `*` can apply matrix multiplication to vectors, whereas in R it does scalar multiplication to each element.


```R
vect  <- 5 + 1:20
vect
```


<ol class=list-inline>
	<li>6</li>
	<li>7</li>
	<li>8</li>
	<li>9</li>
	<li>10</li>
	<li>11</li>
	<li>12</li>
	<li>13</li>
	<li>14</li>
	<li>15</li>
	<li>16</li>
	<li>17</li>
	<li>18</li>
	<li>19</li>
	<li>20</li>
	<li>21</li>
	<li>22</li>
	<li>23</li>
	<li>24</li>
	<li>25</li>
</ol>




```R
vect  <- 5 - 1:20
vect
```


<ol class=list-inline>
	<li>4</li>
	<li>3</li>
	<li>2</li>
	<li>1</li>
	<li>0</li>
	<li>-1</li>
	<li>-2</li>
	<li>-3</li>
	<li>-4</li>
	<li>-5</li>
	<li>-6</li>
	<li>-7</li>
	<li>-8</li>
	<li>-9</li>
	<li>-10</li>
	<li>-11</li>
	<li>-12</li>
	<li>-13</li>
	<li>-14</li>
	<li>-15</li>
</ol>




```R
vect  <- 5 * 1:20
vect
```


<ol class=list-inline>
	<li>5</li>
	<li>10</li>
	<li>15</li>
	<li>20</li>
	<li>25</li>
	<li>30</li>
	<li>35</li>
	<li>40</li>
	<li>45</li>
	<li>50</li>
	<li>55</li>
	<li>60</li>
	<li>65</li>
	<li>70</li>
	<li>75</li>
	<li>80</li>
	<li>85</li>
	<li>90</li>
	<li>95</li>
	<li>100</li>
</ol>




```R
vect  <- 5 / 1:20
print(vect)
```

     [1] 5.0000000 2.5000000 1.6666667 1.2500000 1.0000000 0.8333333 0.7142857
     [8] 0.6250000 0.5555556 0.5000000 0.4545455 0.4166667 0.3846154 0.3571429
    [15] 0.3333333 0.3125000 0.2941176 0.2777778 0.2631579 0.2500000


Don't get confused with print. We added just for purpose of presentation. The numbers in `[]` indicates the index of the first element in the row.

*Note:* We will see matrix multiplication later in this course when needed.


```R
options(repr.plot.width=4, repr.plot.height=4) # don't use in your code! It is for only presentation!
plot(vect)
```


![png](A%20short%20introduction%20to%20R_files/A%20short%20introduction%20to%20R_24_0.png)



```R
#
vect <- vect + rnorm(20)
head(vect)
plot(vect)
#
```


<ol class=list-inline>
	<li>7.71744838299098</li>
	<li>3.20741125258476</li>
	<li>-0.0872912399020493</li>
	<li>2.01697240403632</li>
	<li>1.79591125560046</li>
	<li>1.4771499649891</li>
</ol>




![png](A%20short%20introduction%20to%20R_files/A%20short%20introduction%20to%20R_25_1.png)



```R
exchangeRate <- 100 + cumsum(rnorm(50))
plot(exchangeRate,type='l')
```


![png](A%20short%20introduction%20to%20R_files/A%20short%20introduction%20to%20R_26_0.png)


## Character
As for numeric, character can indicate a letter ora vector of letters. A character variable can be defined in 2 ways; either by using " or using ':


```R
x <- 'a'
x
class(x)
```


'a'



'character'



```R
x <- "a"
x
class(x)
```


'a'



'character'



```R
x <- "1"
x
class(x)
```


'1'



'character'



```R
x <- c("a","b","c")
x
class(x)
```


<ol class=list-inline>
	<li>'a'</li>
	<li>'b'</li>
	<li>'c'</li>
</ol>




'character'


### String manipulation
There will be a couple of times we will need to manipulate strings to have an organized output or report. Here are basic functions in R that are used for manipulating strings:

* paste0(): Used to concatenate strings
* strsplit(): Used to divide strings
* substr(): Used to extract a part of a given string
* gsub()  : Used to substitute a given pattern with another
* grepl() : Used for finding indices of a list that involves a given pattern
* as.numeric(): Converts character to numeric
* as.character(): Converts numeric to character


```R
x <- letters # english lower case letters
x <- LETTERS # english upper case letters
head(x)
x_collapsed <- paste0(LETTERS,collapse = "-")
```


<ol class=list-inline>
	<li>'A'</li>
	<li>'B'</li>
	<li>'C'</li>
	<li>'D'</li>
	<li>'E'</li>
	<li>'F'</li>
</ol>




```R
users <- paste0("User","-",1:10)
users
```


<ol class=list-inline>
	<li>'User-1'</li>
	<li>'User-2'</li>
	<li>'User-3'</li>
	<li>'User-4'</li>
	<li>'User-5'</li>
	<li>'User-6'</li>
	<li>'User-7'</li>
	<li>'User-8'</li>
	<li>'User-9'</li>
	<li>'User-10'</li>
</ol>




```R
##
userStats <- rnorm(10)
names(userStats) <- users
userStats

```


<dl class=dl-horizontal>
	<dt>User-1</dt>
		<dd>0.51526646383187</dd>
	<dt>User-2</dt>
		<dd>-0.8244273966988</dd>
	<dt>User-3</dt>
		<dd>-1.41079924791901</dd>
	<dt>User-4</dt>
		<dd>-0.502089303225603</dd>
	<dt>User-5</dt>
		<dd>-0.717050898149171</dd>
	<dt>User-6</dt>
		<dd>-1.30205433064672</dd>
	<dt>User-7</dt>
		<dd>0.239466850841458</dd>
	<dt>User-8</dt>
		<dd>0.897691141184842</dd>
	<dt>User-9</dt>
		<dd>-3.49961716758328</dd>
	<dt>User-10</dt>
		<dd>1.00703830692939</dd>
</dl>




```R
class(userStats)
```


'numeric'



```R
userIndex <- names(userStats)
userIndex
```


<ol class=list-inline>
	<li>'User-1'</li>
	<li>'User-2'</li>
	<li>'User-3'</li>
	<li>'User-4'</li>
	<li>'User-5'</li>
	<li>'User-6'</li>
	<li>'User-7'</li>
	<li>'User-8'</li>
	<li>'User-9'</li>
	<li>'User-10'</li>
</ol>




```R
userIndex <- names(userStats)
userIndex

userIndex <- substr(userIndex,6,7)
userIndex <- as.numeric(userIndex)
userIndex
```


<ol class=list-inline>
	<li>'User-1'</li>
	<li>'User-2'</li>
	<li>'User-3'</li>
	<li>'User-4'</li>
	<li>'User-5'</li>
	<li>'User-6'</li>
	<li>'User-7'</li>
	<li>'User-8'</li>
	<li>'User-9'</li>
	<li>'User-10'</li>
</ol>




<ol class=list-inline>
	<li>1</li>
	<li>2</li>
	<li>3</li>
	<li>4</li>
	<li>5</li>
	<li>6</li>
	<li>7</li>
	<li>8</li>
	<li>9</li>
	<li>10</li>
</ol>



#### Or


```R
userIndex <- names(userStats)
userIndex

userIndex <- strsplit(userIndex,"-")
userIndex <- sapply(userIndex,function(i) i[2]) # an advanced function
userIndex <- as.numeric(userIndex)
userIndex
                    
```


<ol class=list-inline>
	<li>'User-1'</li>
	<li>'User-2'</li>
	<li>'User-3'</li>
	<li>'User-4'</li>
	<li>'User-5'</li>
	<li>'User-6'</li>
	<li>'User-7'</li>
	<li>'User-8'</li>
	<li>'User-9'</li>
	<li>'User-10'</li>
</ol>




<ol class=list-inline>
	<li>1</li>
	<li>2</li>
	<li>3</li>
	<li>4</li>
	<li>5</li>
	<li>6</li>
	<li>7</li>
	<li>8</li>
	<li>9</li>
	<li>10</li>
</ol>



### Indexing and Slicing


```R
x <- letters
x[-(1:10)]
x[-c(2,4,6)]
x[-c(2,4,6:length(x))]
```


<ol class=list-inline>
	<li>'k'</li>
	<li>'l'</li>
	<li>'m'</li>
	<li>'n'</li>
	<li>'o'</li>
	<li>'p'</li>
	<li>'q'</li>
	<li>'r'</li>
	<li>'s'</li>
	<li>'t'</li>
	<li>'u'</li>
	<li>'v'</li>
	<li>'w'</li>
	<li>'x'</li>
	<li>'y'</li>
	<li>'z'</li>
</ol>




<ol class=list-inline>
	<li>'a'</li>
	<li>'c'</li>
	<li>'e'</li>
	<li>'g'</li>
	<li>'h'</li>
	<li>'i'</li>
	<li>'j'</li>
	<li>'k'</li>
	<li>'l'</li>
	<li>'m'</li>
	<li>'n'</li>
	<li>'o'</li>
	<li>'p'</li>
	<li>'q'</li>
	<li>'r'</li>
	<li>'s'</li>
	<li>'t'</li>
	<li>'u'</li>
	<li>'v'</li>
	<li>'w'</li>
	<li>'x'</li>
	<li>'y'</li>
	<li>'z'</li>
</ol>




<ol class=list-inline>
	<li>'a'</li>
	<li>'c'</li>
	<li>'e'</li>
</ol>




```R
## Subscripts ##
fruits <- c(rep("Apples",3),rep("Bananas",3),rep("Oranges",4))
fruits <- sample(fruits)
fruits
```


<ol class=list-inline>
	<li>'Apples'</li>
	<li>'Oranges'</li>
	<li>'Oranges'</li>
	<li>'Oranges'</li>
	<li>'Apples'</li>
	<li>'Bananas'</li>
	<li>'Apples'</li>
	<li>'Oranges'</li>
	<li>'Bananas'</li>
	<li>'Bananas'</li>
</ol>




```R
fruits[1:5]
```


<ol class=list-inline>
	<li>'Apples'</li>
	<li>'Oranges'</li>
	<li>'Oranges'</li>
	<li>'Oranges'</li>
	<li>'Apples'</li>
</ol>




```R
sub_fruits  <- fruits[fruits == "Apples"]
sub_fruits
sub_fruits2 <- fruits[fruits %in% c("Apples","Oranges")]
sub_fruits2
sub_fruits3 <- fruits[grepl("e",fruits)] # the elements containing string e
sub_fruits3
sub_fruits4 <- fruits[grepl("^A",fruits)] # the elements starts with A
sub_fruits4
sub_fruits5 <- fruits[grepl(".*a",fruits)] # the elements containing a
sub_fruits5
sub_fruits6 <- fruits[grepl(".*[Aa]",fruits)] # the elements containing A or a
sub_fruits6
```


<ol class=list-inline>
	<li>'Apples'</li>
	<li>'Apples'</li>
	<li>'Apples'</li>
</ol>




<ol class=list-inline>
	<li>'Apples'</li>
	<li>'Oranges'</li>
	<li>'Oranges'</li>
	<li>'Oranges'</li>
	<li>'Apples'</li>
	<li>'Apples'</li>
	<li>'Oranges'</li>
</ol>




<ol class=list-inline>
	<li>'Apples'</li>
	<li>'Oranges'</li>
	<li>'Oranges'</li>
	<li>'Oranges'</li>
	<li>'Apples'</li>
	<li>'Apples'</li>
	<li>'Oranges'</li>
</ol>




<ol class=list-inline>
	<li>'Apples'</li>
	<li>'Apples'</li>
	<li>'Apples'</li>
</ol>




<ol class=list-inline>
	<li>'Oranges'</li>
	<li>'Oranges'</li>
	<li>'Oranges'</li>
	<li>'Bananas'</li>
	<li>'Oranges'</li>
	<li>'Bananas'</li>
	<li>'Bananas'</li>
</ol>




<ol class=list-inline>
	<li>'Apples'</li>
	<li>'Oranges'</li>
	<li>'Oranges'</li>
	<li>'Oranges'</li>
	<li>'Apples'</li>
	<li>'Bananas'</li>
	<li>'Apples'</li>
	<li>'Oranges'</li>
	<li>'Bananas'</li>
	<li>'Bananas'</li>
</ol>



## Matrices
Matrices in R are nothing more than binded vectors. The widely used Here are basic functions used for creating and manipulating matrices:

* matrix() is used to create matrices
* cbind() is used to bind a matrix or a vector columnwise with another matrix or vector
* rbind() is used to bind a matrix or a vector rowwise with another matrix or vector
* nrow() returns number of rows of the matrix
* ncol() returns number of columns of the matrix
* dim() returns number of rows and columns of the matrix


```R
x <- matrix(1:30) # by default creates a 30x1 column vector 
x <- matrix(1:30,5) # with 5 rows
x
```


<table>
<tbody>
	<tr><td>1 </td><td> 6</td><td>11</td><td>16</td><td>21</td><td>26</td></tr>
	<tr><td>2 </td><td> 7</td><td>12</td><td>17</td><td>22</td><td>27</td></tr>
	<tr><td>3 </td><td> 8</td><td>13</td><td>18</td><td>23</td><td>28</td></tr>
	<tr><td>4 </td><td> 9</td><td>14</td><td>19</td><td>24</td><td>29</td></tr>
	<tr><td>5 </td><td>10</td><td>15</td><td>20</td><td>25</td><td>30</td></tr>
</tbody>
</table>




```R
x <- matrix(1:30,,5) # with 5 columns
x

```


<table>
<tbody>
	<tr><td>1 </td><td> 7</td><td>13</td><td>19</td><td>25</td></tr>
	<tr><td>2 </td><td> 8</td><td>14</td><td>20</td><td>26</td></tr>
	<tr><td>3 </td><td> 9</td><td>15</td><td>21</td><td>27</td></tr>
	<tr><td>4 </td><td>10</td><td>16</td><td>22</td><td>28</td></tr>
	<tr><td>5 </td><td>11</td><td>17</td><td>23</td><td>29</td></tr>
	<tr><td>6 </td><td>12</td><td>18</td><td>24</td><td>30</td></tr>
</tbody>
</table>




```R
x <- matrix(,3,4) # matrix of NA
x
```


<table>
<tbody>
	<tr><td>NA</td><td>NA</td><td>NA</td><td>NA</td></tr>
	<tr><td>NA</td><td>NA</td><td>NA</td><td>NA</td></tr>
	<tr><td>NA</td><td>NA</td><td>NA</td><td>NA</td></tr>
</tbody>
</table>




```R
x <- matrix(0,3,4) # matrix of zeros
x
```


<table>
<tbody>
	<tr><td>0</td><td>0</td><td>0</td><td>0</td></tr>
	<tr><td>0</td><td>0</td><td>0</td><td>0</td></tr>
	<tr><td>0</td><td>0</td><td>0</td><td>0</td></tr>
</tbody>
</table>




```R
x <- matrix(sample(30),5) # matrix of shuffled numbers of 1 to 30
x
```


<table>
<tbody>
	<tr><td>27</td><td>22</td><td> 1</td><td>11</td><td>24</td><td>14</td></tr>
	<tr><td> 2</td><td> 9</td><td>21</td><td>25</td><td>29</td><td>26</td></tr>
	<tr><td>10</td><td> 3</td><td>30</td><td> 4</td><td> 7</td><td>17</td></tr>
	<tr><td>20</td><td>19</td><td>12</td><td>28</td><td>23</td><td> 8</td></tr>
	<tr><td>16</td><td>13</td><td> 5</td><td>15</td><td> 6</td><td>18</td></tr>
</tbody>
</table>




```R
dim(x)
nrow(x)
ncol(x)
```


<ol class=list-inline>
	<li>5</li>
	<li>6</li>
</ol>




5



6


### Generating Matrices


```R
x <- seq(-3,3,.1)
y <- x^2

dat <- cbind(x,y)
dat
```


<table>
<thead><tr><th scope=col>x</th><th scope=col>y</th></tr></thead>
<tbody>
	<tr><td>-3.0</td><td>9.00</td></tr>
	<tr><td>-2.9</td><td>8.41</td></tr>
	<tr><td>-2.8</td><td>7.84</td></tr>
	<tr><td>-2.7</td><td>7.29</td></tr>
	<tr><td>-2.6</td><td>6.76</td></tr>
	<tr><td>-2.5</td><td>6.25</td></tr>
	<tr><td>-2.4</td><td>5.76</td></tr>
	<tr><td>-2.3</td><td>5.29</td></tr>
	<tr><td>-2.2</td><td>4.84</td></tr>
	<tr><td>-2.1</td><td>4.41</td></tr>
	<tr><td>-2.0</td><td>4.00</td></tr>
	<tr><td>-1.9</td><td>3.61</td></tr>
	<tr><td>-1.8</td><td>3.24</td></tr>
	<tr><td>-1.7</td><td>2.89</td></tr>
	<tr><td>-1.6</td><td>2.56</td></tr>
	<tr><td>-1.5</td><td>2.25</td></tr>
	<tr><td>-1.4</td><td>1.96</td></tr>
	<tr><td>-1.3</td><td>1.69</td></tr>
	<tr><td>-1.2</td><td>1.44</td></tr>
	<tr><td>-1.1</td><td>1.21</td></tr>
	<tr><td>-1.0</td><td>1.00</td></tr>
	<tr><td>-0.9</td><td>0.81</td></tr>
	<tr><td>-0.8</td><td>0.64</td></tr>
	<tr><td>-0.7</td><td>0.49</td></tr>
	<tr><td>-0.6</td><td>0.36</td></tr>
	<tr><td>-0.5</td><td>0.25</td></tr>
	<tr><td>-0.4</td><td>0.16</td></tr>
	<tr><td>-0.3</td><td>0.09</td></tr>
	<tr><td>-0.2</td><td>0.04</td></tr>
	<tr><td>-0.1</td><td>0.01</td></tr>
	<tr><td>⋮</td><td>⋮</td></tr>
	<tr><td>0.1 </td><td>0.01</td></tr>
	<tr><td>0.2 </td><td>0.04</td></tr>
	<tr><td>0.3 </td><td>0.09</td></tr>
	<tr><td>0.4 </td><td>0.16</td></tr>
	<tr><td>0.5 </td><td>0.25</td></tr>
	<tr><td>0.6 </td><td>0.36</td></tr>
	<tr><td>0.7 </td><td>0.49</td></tr>
	<tr><td>0.8 </td><td>0.64</td></tr>
	<tr><td>0.9 </td><td>0.81</td></tr>
	<tr><td>1.0 </td><td>1.00</td></tr>
	<tr><td>1.1 </td><td>1.21</td></tr>
	<tr><td>1.2 </td><td>1.44</td></tr>
	<tr><td>1.3 </td><td>1.69</td></tr>
	<tr><td>1.4 </td><td>1.96</td></tr>
	<tr><td>1.5 </td><td>2.25</td></tr>
	<tr><td>1.6 </td><td>2.56</td></tr>
	<tr><td>1.7 </td><td>2.89</td></tr>
	<tr><td>1.8 </td><td>3.24</td></tr>
	<tr><td>1.9 </td><td>3.61</td></tr>
	<tr><td>2.0 </td><td>4.00</td></tr>
	<tr><td>2.1 </td><td>4.41</td></tr>
	<tr><td>2.2 </td><td>4.84</td></tr>
	<tr><td>2.3 </td><td>5.29</td></tr>
	<tr><td>2.4 </td><td>5.76</td></tr>
	<tr><td>2.5 </td><td>6.25</td></tr>
	<tr><td>2.6 </td><td>6.76</td></tr>
	<tr><td>2.7 </td><td>7.29</td></tr>
	<tr><td>2.8 </td><td>7.84</td></tr>
	<tr><td>2.9 </td><td>8.41</td></tr>
	<tr><td>3.0 </td><td>9.00</td></tr>
</tbody>
</table>




```R
plot(dat)
```


![png](A%20short%20introduction%20to%20R_files/A%20short%20introduction%20to%20R_55_0.png)



```R
colnames(dat)
```


<ol class=list-inline>
	<li>'x'</li>
	<li>'y'</li>
</ol>




```R
colnames(dat) <- c('x', 'f(x)')
plot(dat)
```


![png](A%20short%20introduction%20to%20R_files/A%20short%20introduction%20to%20R_57_0.png)


### Slicing Matrices 
Let's enlarge our data by adding new columns:


```R
dat <- cbind(dat, rnorm(nrow(dat)), 1:nrow(dat))
colnames(dat) <- c('x', 'f(x)', 'y', 'z')
```


```R
dat
```


<table>
<thead><tr><th scope=col>x</th><th scope=col>f(x)</th><th scope=col>y</th><th scope=col>z</th></tr></thead>
<tbody>
	<tr><td>-3.0      </td><td>9.00      </td><td> 0.6317286</td><td> 1        </td></tr>
	<tr><td>-2.9      </td><td>8.41      </td><td> 1.7862972</td><td> 2        </td></tr>
	<tr><td>-2.8      </td><td>7.84      </td><td> 0.5641321</td><td> 3        </td></tr>
	<tr><td>-2.7      </td><td>7.29      </td><td> 0.8598887</td><td> 4        </td></tr>
	<tr><td>-2.6      </td><td>6.76      </td><td> 0.3267461</td><td> 5        </td></tr>
	<tr><td>-2.5      </td><td>6.25      </td><td>-0.1834338</td><td> 6        </td></tr>
	<tr><td>-2.4      </td><td>5.76      </td><td>-0.2053310</td><td> 7        </td></tr>
	<tr><td>-2.3      </td><td>5.29      </td><td>-1.4451208</td><td> 8        </td></tr>
	<tr><td>-2.2      </td><td>4.84      </td><td> 0.8696347</td><td> 9        </td></tr>
	<tr><td>-2.1      </td><td>4.41      </td><td> 0.2476996</td><td>10        </td></tr>
	<tr><td>-2.0      </td><td>4.00      </td><td> 0.1167789</td><td>11        </td></tr>
	<tr><td>-1.9      </td><td>3.61      </td><td>-0.7706393</td><td>12        </td></tr>
	<tr><td>-1.8      </td><td>3.24      </td><td>-0.7671474</td><td>13        </td></tr>
	<tr><td>-1.7      </td><td>2.89      </td><td>-0.2533307</td><td>14        </td></tr>
	<tr><td>-1.6      </td><td>2.56      </td><td>-1.6692930</td><td>15        </td></tr>
	<tr><td>-1.5      </td><td>2.25      </td><td>-0.1175585</td><td>16        </td></tr>
	<tr><td>-1.4      </td><td>1.96      </td><td>-0.2561615</td><td>17        </td></tr>
	<tr><td>-1.3      </td><td>1.69      </td><td>-1.5193785</td><td>18        </td></tr>
	<tr><td>-1.2      </td><td>1.44      </td><td> 1.5534819</td><td>19        </td></tr>
	<tr><td>-1.1      </td><td>1.21      </td><td>-0.3508310</td><td>20        </td></tr>
	<tr><td>-1.0      </td><td>1.00      </td><td>-0.9220345</td><td>21        </td></tr>
	<tr><td>-0.9      </td><td>0.81      </td><td> 0.7907560</td><td>22        </td></tr>
	<tr><td>-0.8      </td><td>0.64      </td><td> 0.3614519</td><td>23        </td></tr>
	<tr><td>-0.7      </td><td>0.49      </td><td>-0.4042914</td><td>24        </td></tr>
	<tr><td>-0.6      </td><td>0.36      </td><td> 0.2727985</td><td>25        </td></tr>
	<tr><td>-0.5      </td><td>0.25      </td><td> 1.0539136</td><td>26        </td></tr>
	<tr><td>-0.4      </td><td>0.16      </td><td>-0.1065618</td><td>27        </td></tr>
	<tr><td>-0.3      </td><td>0.09      </td><td> 0.6267635</td><td>28        </td></tr>
	<tr><td>-0.2      </td><td>0.04      </td><td> 0.2167281</td><td>29        </td></tr>
	<tr><td>-0.1      </td><td>0.01      </td><td> 0.9543869</td><td>30        </td></tr>
	<tr><td>⋮</td><td>⋮</td><td>⋮</td><td>⋮</td></tr>
	<tr><td>0.1        </td><td>0.01       </td><td>-0.64200957</td><td>32         </td></tr>
	<tr><td>0.2        </td><td>0.04       </td><td> 0.04206070</td><td>33         </td></tr>
	<tr><td>0.3        </td><td>0.09       </td><td> 0.69932350</td><td>34         </td></tr>
	<tr><td>0.4        </td><td>0.16       </td><td> 0.36314144</td><td>35         </td></tr>
	<tr><td>0.5        </td><td>0.25       </td><td> 0.48324431</td><td>36         </td></tr>
	<tr><td>0.6        </td><td>0.36       </td><td> 1.18484521</td><td>37         </td></tr>
	<tr><td>0.7        </td><td>0.49       </td><td>-0.20692860</td><td>38         </td></tr>
	<tr><td>0.8        </td><td>0.64       </td><td>-0.44304123</td><td>39         </td></tr>
	<tr><td>0.9        </td><td>0.81       </td><td>-1.33172139</td><td>40         </td></tr>
	<tr><td>1.0        </td><td>1.00       </td><td> 0.96455180</td><td>41         </td></tr>
	<tr><td>1.1        </td><td>1.21       </td><td>-1.30415414</td><td>42         </td></tr>
	<tr><td>1.2        </td><td>1.44       </td><td> 0.82183591</td><td>43         </td></tr>
	<tr><td>1.3        </td><td>1.69       </td><td> 0.01199254</td><td>44         </td></tr>
	<tr><td>1.4        </td><td>1.96       </td><td> 1.50020630</td><td>45         </td></tr>
	<tr><td>1.5        </td><td>2.25       </td><td> 0.82514390</td><td>46         </td></tr>
	<tr><td>1.6        </td><td>2.56       </td><td> 1.90782766</td><td>47         </td></tr>
	<tr><td>1.7        </td><td>2.89       </td><td> 0.67236924</td><td>48         </td></tr>
	<tr><td>1.8        </td><td>3.24       </td><td> 0.54996148</td><td>49         </td></tr>
	<tr><td>1.9        </td><td>3.61       </td><td>-1.50221992</td><td>50         </td></tr>
	<tr><td>2.0        </td><td>4.00       </td><td> 1.18871560</td><td>51         </td></tr>
	<tr><td>2.1        </td><td>4.41       </td><td> 0.40212385</td><td>52         </td></tr>
	<tr><td>2.2        </td><td>4.84       </td><td> 1.06199201</td><td>53         </td></tr>
	<tr><td>2.3        </td><td>5.29       </td><td>-0.75987965</td><td>54         </td></tr>
	<tr><td>2.4        </td><td>5.76       </td><td> 0.32384252</td><td>55         </td></tr>
	<tr><td>2.5        </td><td>6.25       </td><td>-0.08097978</td><td>56         </td></tr>
	<tr><td>2.6        </td><td>6.76       </td><td>-1.17266720</td><td>57         </td></tr>
	<tr><td>2.7        </td><td>7.29       </td><td>-0.04894358</td><td>58         </td></tr>
	<tr><td>2.8        </td><td>7.84       </td><td>-1.15675635</td><td>59         </td></tr>
	<tr><td>2.9        </td><td>8.41       </td><td>-1.97321410</td><td>60         </td></tr>
	<tr><td>3.0        </td><td>9.00       </td><td> 0.75291155</td><td>61         </td></tr>
</tbody>
</table>




```R
dat[,1] # returns the first column of dat
dat[,2] # returns the second column column of dat
dat[,ncol(dat)] # returns the last column of dat
dat[,2:4] # returns a matrix consists of columns 2 to 4
dat[,c(2,4)] # returns a matrix consists of columns 2 and 4
```


```R
dat[2,3] # returns the variable on row 2 and column 3
dat[1:10,] # returns a matrix that is the first 10 rows of the original matrix
head(dat,12)  # returns a matrix that is the first 12 rows of the original matrix
dat[c(2:10,20:28),] # guess what? Yes, returns a matrix consisting the rows 2 to 10 and 20 to 28 of the original one
dat[20:nrow(dat),] # returns last 21 rows of the original matrix
```

### Important note
A matrix cannot handle more than one class of objects. If you bind a vector of characters, then all the numbers will be converted into characters:


```R
lts <- sample(letters,size = nrow(dat), replace = T) # shuffled lowercase letters with amount of number of rows in dat
lts
```


<ol class=list-inline>
	<li>'q'</li>
	<li>'z'</li>
	<li>'k'</li>
	<li>'r'</li>
	<li>'f'</li>
	<li>'x'</li>
	<li>'p'</li>
	<li>'t'</li>
	<li>'u'</li>
	<li>'j'</li>
	<li>'l'</li>
	<li>'j'</li>
	<li>'k'</li>
	<li>'p'</li>
	<li>'x'</li>
	<li>'z'</li>
	<li>'a'</li>
	<li>'i'</li>
	<li>'o'</li>
	<li>'k'</li>
	<li>'o'</li>
	<li>'e'</li>
	<li>'e'</li>
	<li>'d'</li>
	<li>'r'</li>
	<li>'g'</li>
	<li>'e'</li>
	<li>'g'</li>
	<li>'g'</li>
	<li>'w'</li>
	<li>'d'</li>
	<li>'j'</li>
	<li>'x'</li>
	<li>'o'</li>
	<li>'n'</li>
	<li>'u'</li>
	<li>'w'</li>
	<li>'e'</li>
	<li>'q'</li>
	<li>'t'</li>
	<li>'c'</li>
	<li>'m'</li>
	<li>'z'</li>
	<li>'d'</li>
	<li>'g'</li>
	<li>'n'</li>
	<li>'i'</li>
	<li>'e'</li>
	<li>'g'</li>
	<li>'y'</li>
	<li>'t'</li>
	<li>'h'</li>
	<li>'f'</li>
	<li>'l'</li>
	<li>'p'</li>
	<li>'l'</li>
	<li>'z'</li>
	<li>'z'</li>
	<li>'z'</li>
	<li>'i'</li>
	<li>'k'</li>
</ol>




```R
print(cbind(dat, lts))
```

          x                     f(x)                  y                     z   
     [1,] "-3"                  "9"                   "0.631728640981756"   "1" 
     [2,] "-2.9"                "8.41"                "1.78629717676772"    "2" 
     [3,] "-2.8"                "7.84"                "0.564132078235245"   "3" 
     [4,] "-2.7"                "7.29"                "0.859888692895075"   "4" 
     [5,] "-2.6"                "6.76"                "0.326746115107606"   "5" 
     [6,] "-2.5"                "6.25"                "-0.183433837157681"  "6" 
     [7,] "-2.4"                "5.76"                "-0.205331045986884"  "7" 
     [8,] "-2.3"                "5.29"                "-1.44512082716899"   "8" 
     [9,] "-2.2"                "4.84"                "0.869634690817833"   "9" 
    [10,] "-2.1"                "4.41"                "0.247699623001856"   "10"
    [11,] "-2"                  "4"                   "0.116778874616511"   "11"
    [12,] "-1.9"                "3.61"                "-0.770639281734864"  "12"
    [13,] "-1.8"                "3.24"                "-0.76714738984774"   "13"
    [14,] "-1.7"                "2.89"                "-0.253330659051668"  "14"
    [15,] "-1.6"                "2.56"                "-1.66929304694394"   "15"
    [16,] "-1.5"                "2.25"                "-0.117558493924363"  "16"
    [17,] "-1.4"                "1.96"                "-0.256161476853621"  "17"
    [18,] "-1.3"                "1.69"                "-1.51937849691289"   "18"
    [19,] "-1.2"                "1.44"                "1.55348185450571"    "19"
    [20,] "-1.1"                "1.21"                "-0.350831014751645"  "20"
    [21,] "-1"                  "1"                   "-0.922034545921974"  "21"
    [22,] "-0.9"                "0.81"                "0.790755950301949"   "22"
    [23,] "-0.8"                "0.64"                "0.361451905085228"   "23"
    [24,] "-0.7"                "0.49"                "-0.404291365512966"  "24"
    [25,] "-0.6"                "0.36"                "0.272798454015043"   "25"
    [26,] "-0.5"                "0.25"                "1.05391357609131"    "26"
    [27,] "-0.4"                "0.16"                "-0.106561770056208"  "27"
    [28,] "-0.3"                "0.0899999999999999"  "0.62676345475157"    "28"
    [29,] "-0.2"                "0.0399999999999999"  "0.216728093127229"   "29"
    [30,] "-0.0999999999999996" "0.00999999999999993" "0.954386901268376"   "30"
    [31,] "0"                   "0"                   "-1.52891087791459"   "31"
    [32,] "0.1"                 "0.01"                "-0.642009573777081"  "32"
    [33,] "0.2"                 "0.0400000000000001"  "0.0420606973326714"  "33"
    [34,] "0.3"                 "0.0900000000000002"  "0.69932349565247"    "34"
    [35,] "0.4"                 "0.16"                "0.363141442054899"   "35"
    [36,] "0.5"                 "0.25"                "0.483244306168107"   "36"
    [37,] "0.6"                 "0.36"                "1.18484520621272"    "37"
    [38,] "0.7"                 "0.49"                "-0.206928598071665"  "38"
    [39,] "0.8"                 "0.64"                "-0.443041228965531"  "39"
    [40,] "0.9"                 "0.810000000000001"   "-1.33172139331791"   "40"
    [41,] "1"                   "1"                   "0.964551799383469"   "41"
    [42,] "1.1"                 "1.21"                "-1.30415413896921"   "42"
    [43,] "1.2"                 "1.44"                "0.821835905715673"   "43"
    [44,] "1.3"                 "1.69"                "0.0119925437209953"  "44"
    [45,] "1.4"                 "1.96"                "1.50020630366974"    "45"
    [46,] "1.5"                 "2.25"                "0.825143903723192"   "46"
    [47,] "1.6"                 "2.56"                "1.90782766478931"    "47"
    [48,] "1.7"                 "2.89"                "0.672369238522265"   "48"
    [49,] "1.8"                 "3.24"                "0.549961484893436"   "49"
    [50,] "1.9"                 "3.61"                "-1.50221991577919"   "50"
    [51,] "2"                   "4"                   "1.18871559555393"    "51"
    [52,] "2.1"                 "4.41"                "0.402123852312524"   "52"
    [53,] "2.2"                 "4.84"                "1.06199201300813"    "53"
    [54,] "2.3"                 "5.29"                "-0.759879648391992"  "54"
    [55,] "2.4"                 "5.76"                "0.323842516043823"   "55"
    [56,] "2.5"                 "6.25"                "-0.0809797816458968" "56"
    [57,] "2.6"                 "6.76"                "-1.17266720071197"   "57"
    [58,] "2.7"                 "7.29"                "-0.0489435837385603" "58"
    [59,] "2.8"                 "7.84"                "-1.15675635215702"   "59"
    [60,] "2.9"                 "8.41"                "-1.97321409900285"   "60"
    [61,] "3"                   "9"                   "0.752911549582244"   "61"
          lts
     [1,] "q"
     [2,] "z"
     [3,] "k"
     [4,] "r"
     [5,] "f"
     [6,] "x"
     [7,] "p"
     [8,] "t"
     [9,] "u"
    [10,] "j"
    [11,] "l"
    [12,] "j"
    [13,] "k"
    [14,] "p"
    [15,] "x"
    [16,] "z"
    [17,] "a"
    [18,] "i"
    [19,] "o"
    [20,] "k"
    [21,] "o"
    [22,] "e"
    [23,] "e"
    [24,] "d"
    [25,] "r"
    [26,] "g"
    [27,] "e"
    [28,] "g"
    [29,] "g"
    [30,] "w"
    [31,] "d"
    [32,] "j"
    [33,] "x"
    [34,] "o"
    [35,] "n"
    [36,] "u"
    [37,] "w"
    [38,] "e"
    [39,] "q"
    [40,] "t"
    [41,] "c"
    [42,] "m"
    [43,] "z"
    [44,] "d"
    [45,] "g"
    [46,] "n"
    [47,] "i"
    [48,] "e"
    [49,] "g"
    [50,] "y"
    [51,] "t"
    [52,] "h"
    [53,] "f"
    [54,] "l"
    [55,] "p"
    [56,] "l"
    [57,] "z"
    [58,] "z"
    [59,] "z"
    [60,] "i"
    [61,] "k"


## DataFrames
DataFrames are most commonly used data objects in R. It is flexible; contrary to matrix objects, it can contain more than 1 class of objects.


```R
dat    <- data.frame(dat)
newdat <- cbind(dat,lts)
print(newdat)
```

          x f.x.           y  z lts
    1  -3.0 9.00  0.63172864  1   q
    2  -2.9 8.41  1.78629718  2   z
    3  -2.8 7.84  0.56413208  3   k
    4  -2.7 7.29  0.85988869  4   r
    5  -2.6 6.76  0.32674612  5   f
    6  -2.5 6.25 -0.18343384  6   x
    7  -2.4 5.76 -0.20533105  7   p
    8  -2.3 5.29 -1.44512083  8   t
    9  -2.2 4.84  0.86963469  9   u
    10 -2.1 4.41  0.24769962 10   j
    11 -2.0 4.00  0.11677887 11   l
    12 -1.9 3.61 -0.77063928 12   j
    13 -1.8 3.24 -0.76714739 13   k
    14 -1.7 2.89 -0.25333066 14   p
    15 -1.6 2.56 -1.66929305 15   x
    16 -1.5 2.25 -0.11755849 16   z
    17 -1.4 1.96 -0.25616148 17   a
    18 -1.3 1.69 -1.51937850 18   i
    19 -1.2 1.44  1.55348185 19   o
    20 -1.1 1.21 -0.35083101 20   k
    21 -1.0 1.00 -0.92203455 21   o
    22 -0.9 0.81  0.79075595 22   e
    23 -0.8 0.64  0.36145191 23   e
    24 -0.7 0.49 -0.40429137 24   d
    25 -0.6 0.36  0.27279845 25   r
    26 -0.5 0.25  1.05391358 26   g
    27 -0.4 0.16 -0.10656177 27   e
    28 -0.3 0.09  0.62676345 28   g
    29 -0.2 0.04  0.21672809 29   g
    30 -0.1 0.01  0.95438690 30   w
    31  0.0 0.00 -1.52891088 31   d
    32  0.1 0.01 -0.64200957 32   j
    33  0.2 0.04  0.04206070 33   x
    34  0.3 0.09  0.69932350 34   o
    35  0.4 0.16  0.36314144 35   n
    36  0.5 0.25  0.48324431 36   u
    37  0.6 0.36  1.18484521 37   w
    38  0.7 0.49 -0.20692860 38   e
    39  0.8 0.64 -0.44304123 39   q
    40  0.9 0.81 -1.33172139 40   t
    41  1.0 1.00  0.96455180 41   c
    42  1.1 1.21 -1.30415414 42   m
    43  1.2 1.44  0.82183591 43   z
    44  1.3 1.69  0.01199254 44   d
    45  1.4 1.96  1.50020630 45   g
    46  1.5 2.25  0.82514390 46   n
    47  1.6 2.56  1.90782766 47   i
    48  1.7 2.89  0.67236924 48   e
    49  1.8 3.24  0.54996148 49   g
    50  1.9 3.61 -1.50221992 50   y
    51  2.0 4.00  1.18871560 51   t
    52  2.1 4.41  0.40212385 52   h
    53  2.2 4.84  1.06199201 53   f
    54  2.3 5.29 -0.75987965 54   l
    55  2.4 5.76  0.32384252 55   p
    56  2.5 6.25 -0.08097978 56   l
    57  2.6 6.76 -1.17266720 57   z
    58  2.7 7.29 -0.04894358 58   z
    59  2.8 7.84 -1.15675635 59   z
    60  2.9 8.41 -1.97321410 60   i
    61  3.0 9.00  0.75291155 61   k



```R
class(newdat)
```


'data.frame'



```R
class(newdat$x)
```


'numeric'



```R
class(newdat$lts) # returns factor (a new class which is an ordered string data. Don't get confused. Just a detail)
```


'factor'


Instead of using cbind, you can also add new data to data.frame as follows: 


```R
newdat$yetanothernewseries <- rnorm(nrow(dat))
```


```R
newdat
```


<table>
<thead><tr><th scope=col>x</th><th scope=col>f.x.</th><th scope=col>y</th><th scope=col>z</th><th scope=col>lts</th><th scope=col>yetanothernewseries</th></tr></thead>
<tbody>
	<tr><td>-3.0       </td><td>9.00       </td><td> 0.6317286 </td><td> 1         </td><td>q          </td><td>-1.14922511</td></tr>
	<tr><td>-2.9       </td><td>8.41       </td><td> 1.7862972 </td><td> 2         </td><td>z          </td><td>-1.38085469</td></tr>
	<tr><td>-2.8       </td><td>7.84       </td><td> 0.5641321 </td><td> 3         </td><td>k          </td><td> 0.80587033</td></tr>
	<tr><td>-2.7       </td><td>7.29       </td><td> 0.8598887 </td><td> 4         </td><td>r          </td><td>-0.72398591</td></tr>
	<tr><td>-2.6       </td><td>6.76       </td><td> 0.3267461 </td><td> 5         </td><td>f          </td><td>-1.64106812</td></tr>
	<tr><td>-2.5       </td><td>6.25       </td><td>-0.1834338 </td><td> 6         </td><td>x          </td><td>-0.71583695</td></tr>
	<tr><td>-2.4       </td><td>5.76       </td><td>-0.2053310 </td><td> 7         </td><td>p          </td><td>-1.28983245</td></tr>
	<tr><td>-2.3       </td><td>5.29       </td><td>-1.4451208 </td><td> 8         </td><td>t          </td><td>-0.09307485</td></tr>
	<tr><td>-2.2       </td><td>4.84       </td><td> 0.8696347 </td><td> 9         </td><td>u          </td><td>-0.93475799</td></tr>
	<tr><td>-2.1       </td><td>4.41       </td><td> 0.2476996 </td><td>10         </td><td>j          </td><td> 1.09936856</td></tr>
	<tr><td>-2.0       </td><td>4.00       </td><td> 0.1167789 </td><td>11         </td><td>l          </td><td>-0.61401547</td></tr>
	<tr><td>-1.9       </td><td>3.61       </td><td>-0.7706393 </td><td>12         </td><td>j          </td><td>-0.19705772</td></tr>
	<tr><td>-1.8       </td><td>3.24       </td><td>-0.7671474 </td><td>13         </td><td>k          </td><td> 1.47012127</td></tr>
	<tr><td>-1.7       </td><td>2.89       </td><td>-0.2533307 </td><td>14         </td><td>p          </td><td> 0.58184996</td></tr>
	<tr><td>-1.6       </td><td>2.56       </td><td>-1.6692930 </td><td>15         </td><td>x          </td><td> 0.86236779</td></tr>
	<tr><td>-1.5       </td><td>2.25       </td><td>-0.1175585 </td><td>16         </td><td>z          </td><td> 0.42294166</td></tr>
	<tr><td>-1.4       </td><td>1.96       </td><td>-0.2561615 </td><td>17         </td><td>a          </td><td> 0.04708556</td></tr>
	<tr><td>-1.3       </td><td>1.69       </td><td>-1.5193785 </td><td>18         </td><td>i          </td><td>-1.38179734</td></tr>
	<tr><td>-1.2       </td><td>1.44       </td><td> 1.5534819 </td><td>19         </td><td>o          </td><td> 0.87422108</td></tr>
	<tr><td>-1.1       </td><td>1.21       </td><td>-0.3508310 </td><td>20         </td><td>k          </td><td>-0.21563780</td></tr>
	<tr><td>-1.0       </td><td>1.00       </td><td>-0.9220345 </td><td>21         </td><td>o          </td><td>-0.79638604</td></tr>
	<tr><td>-0.9       </td><td>0.81       </td><td> 0.7907560 </td><td>22         </td><td>e          </td><td> 0.90356042</td></tr>
	<tr><td>-0.8       </td><td>0.64       </td><td> 0.3614519 </td><td>23         </td><td>e          </td><td>-1.14567854</td></tr>
	<tr><td>-0.7       </td><td>0.49       </td><td>-0.4042914 </td><td>24         </td><td>d          </td><td> 2.42733982</td></tr>
	<tr><td>-0.6       </td><td>0.36       </td><td> 0.2727985 </td><td>25         </td><td>r          </td><td> 0.02971823</td></tr>
	<tr><td>-0.5       </td><td>0.25       </td><td> 1.0539136 </td><td>26         </td><td>g          </td><td> 0.77217907</td></tr>
	<tr><td>-0.4       </td><td>0.16       </td><td>-0.1065618 </td><td>27         </td><td>e          </td><td> 0.47734447</td></tr>
	<tr><td>-0.3       </td><td>0.09       </td><td> 0.6267635 </td><td>28         </td><td>g          </td><td> 1.97251288</td></tr>
	<tr><td>-0.2       </td><td>0.04       </td><td> 0.2167281 </td><td>29         </td><td>g          </td><td> 0.31944205</td></tr>
	<tr><td>-0.1       </td><td>0.01       </td><td> 0.9543869 </td><td>30         </td><td>w          </td><td> 1.73596479</td></tr>
	<tr><td>⋮</td><td>⋮</td><td>⋮</td><td>⋮</td><td>⋮</td><td>⋮</td></tr>
	<tr><td>0.1        </td><td>0.01       </td><td>-0.64200957</td><td>32         </td><td>j          </td><td>-0.13301901</td></tr>
	<tr><td>0.2        </td><td>0.04       </td><td> 0.04206070</td><td>33         </td><td>x          </td><td> 0.86011501</td></tr>
	<tr><td>0.3        </td><td>0.09       </td><td> 0.69932350</td><td>34         </td><td>o          </td><td> 1.52441053</td></tr>
	<tr><td>0.4        </td><td>0.16       </td><td> 0.36314144</td><td>35         </td><td>n          </td><td> 1.68963736</td></tr>
	<tr><td>0.5        </td><td>0.25       </td><td> 0.48324431</td><td>36         </td><td>u          </td><td>-1.66304556</td></tr>
	<tr><td>0.6        </td><td>0.36       </td><td> 1.18484521</td><td>37         </td><td>w          </td><td>-0.27645058</td></tr>
	<tr><td>0.7        </td><td>0.49       </td><td>-0.20692860</td><td>38         </td><td>e          </td><td> 1.01294303</td></tr>
	<tr><td>0.8        </td><td>0.64       </td><td>-0.44304123</td><td>39         </td><td>q          </td><td> 1.29702358</td></tr>
	<tr><td>0.9        </td><td>0.81       </td><td>-1.33172139</td><td>40         </td><td>t          </td><td> 0.22732102</td></tr>
	<tr><td>1.0        </td><td>1.00       </td><td> 0.96455180</td><td>41         </td><td>c          </td><td>-0.40084865</td></tr>
	<tr><td>1.1        </td><td>1.21       </td><td>-1.30415414</td><td>42         </td><td>m          </td><td> 1.56959024</td></tr>
	<tr><td>1.2        </td><td>1.44       </td><td> 0.82183591</td><td>43         </td><td>z          </td><td> 0.71766532</td></tr>
	<tr><td>1.3        </td><td>1.69       </td><td> 0.01199254</td><td>44         </td><td>d          </td><td> 0.62647573</td></tr>
	<tr><td>1.4        </td><td>1.96       </td><td> 1.50020630</td><td>45         </td><td>g          </td><td>-0.29176324</td></tr>
	<tr><td>1.5        </td><td>2.25       </td><td> 0.82514390</td><td>46         </td><td>n          </td><td>-2.64693452</td></tr>
	<tr><td>1.6        </td><td>2.56       </td><td> 1.90782766</td><td>47         </td><td>i          </td><td> 0.84441347</td></tr>
	<tr><td>1.7        </td><td>2.89       </td><td> 0.67236924</td><td>48         </td><td>e          </td><td>-1.08644148</td></tr>
	<tr><td>1.8        </td><td>3.24       </td><td> 0.54996148</td><td>49         </td><td>g          </td><td>-0.34240263</td></tr>
	<tr><td>1.9        </td><td>3.61       </td><td>-1.50221992</td><td>50         </td><td>y          </td><td> 1.74812371</td></tr>
	<tr><td>2.0        </td><td>4.00       </td><td> 1.18871560</td><td>51         </td><td>t          </td><td>-1.15744279</td></tr>
	<tr><td>2.1        </td><td>4.41       </td><td> 0.40212385</td><td>52         </td><td>h          </td><td>-1.10604696</td></tr>
	<tr><td>2.2        </td><td>4.84       </td><td> 1.06199201</td><td>53         </td><td>f          </td><td>-0.74523085</td></tr>
	<tr><td>2.3        </td><td>5.29       </td><td>-0.75987965</td><td>54         </td><td>l          </td><td> 0.26944821</td></tr>
	<tr><td>2.4        </td><td>5.76       </td><td> 0.32384252</td><td>55         </td><td>p          </td><td> 0.68349544</td></tr>
	<tr><td>2.5        </td><td>6.25       </td><td>-0.08097978</td><td>56         </td><td>l          </td><td>-0.60571954</td></tr>
	<tr><td>2.6        </td><td>6.76       </td><td>-1.17266720</td><td>57         </td><td>z          </td><td> 1.66430605</td></tr>
	<tr><td>2.7        </td><td>7.29       </td><td>-0.04894358</td><td>58         </td><td>z          </td><td> 0.07920115</td></tr>
	<tr><td>2.8        </td><td>7.84       </td><td>-1.15675635</td><td>59         </td><td>z          </td><td> 1.41162117</td></tr>
	<tr><td>2.9        </td><td>8.41       </td><td>-1.97321410</td><td>60         </td><td>i          </td><td>-0.30448349</td></tr>
	<tr><td>3.0        </td><td>9.00       </td><td> 0.75291155</td><td>61         </td><td>k          </td><td>-0.39716830</td></tr>
</tbody>
</table>


