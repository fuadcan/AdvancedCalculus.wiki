

# How to Install R and Rstudio

Installation in Windows and Mac is pretty straightforward, just download,open installation file, press next for a couple of times and done. Depending on which operating system you are using, it has different installation files and setup. For Windows or Mac, you can download R from CRAN and Rstudio from rstudio.com for free. If you are using Linux, we recommend you to follow other instructions than in CRAN:

### Windows

The installation files can be downloaded from the following links:
* R project: Go to https://cran.r-project.org/bin/windows/base/ and click _Download R x.x.x for Windows_.
* Rstudio: Go to https://www.rstudio.com/products/rstudio/download/. At the below of the page under _Installers for Supported Platforms_ title click on __RStudio 1.1.xxx - Windows Vista/7/8/10__.

#### Installation
1. Install R first:
  * Open the R installation file. The setup wizard will guide you, you don't need to specify anything, follow the default procedures until the last step.
  * Important note: If you are using a 64 bit computer (you most probably are), uncheck the 32 bit installation files __at the last step of the installation wizard__.
2. Install Rstudio:
  * Open Rstudio installation file. 
  * It will detect the location of R, so you don't need to specify anything in the installation wizard. Follow the instructions and done!


### (Mac) OS X 

The installation files can be downloaded from the following links:
* R project: Go to https://cran.r-project.org/bin/macosx/ and click on _Download R-x.x.x.pkg_ on the right.
* (Optional) Go to https://www.xquartz.org/ and download XQuartz-2.x.xx.dmg. 
* Rstudio: Go to https://www.rstudio.com/products/rstudio/download/. At the below of the page under _Installers for Supported Platforms_ title click on __RStudio 1.1.xxx - Mac OS X 10.6+ (64-bit)__.

#### Installation
1. Install R first: 
  * Open the R installation file. 
  * The setup wizard will guide you, you don't need to specify anything, follow the default procedures.
2. (Optional) Install Xquartz:
  * Open the Xquartz installation file.
  * As in R installation follow the default procedures.
3. Install Rstudio: 
  * Open the Rstudio installation file
  * A window will pop up and ask you to drag Rstudio to Applications folder. Drag Rstudio to Applications and done!

#### Still having problems?
If you have struggles, don't hesitate to mail to fcbeylunioglu@uwaterloo.ca or fcbeylun@uwaterloo.ca

### Ubuntu

We recommend you to follow Digitalocean website for installation instructions:

Ubuntu 18.04

https://www.digitalocean.com/community/tutorials/how-to-install-r-on-ubuntu-18-04

Ubuntu 16.04

https://www.digitalocean.com/community/tutorials/how-to-install-r-on-ubuntu-16-04-2

Ubuntu 14.04

https://www.digitalocean.com/community/tutorials/how-to-set-up-r-on-ubuntu-14-04

Ubuntu in general:

https://cran.r-project.org/bin/linux/ubuntu/README.html


#### Installing RStudio

Go to https://www.rstudio.com/products/rstudio/download/. Click on __RStudio 1.1.xxx - Ubuntu 16.04+/Debian 9+ (64-bit)__. Important note: If you are using a 32 bit machine, choose 32 bit just below 64 bit version.

##### Alternatively:
If you are using Ubuntu, you _may also_ choose to install from Terminal. It requires adding a trusted repository and if you have followed the above instructions to install R on Ubuntu for 16.04 or 14.04, you can just type in Terminal:

`sudo apt-get install rstudio`



## Still having troubles?
If you have any further questions or having troubles, don't hesitate to mail to fcbeylunioglu@uwaterloo.ca.
