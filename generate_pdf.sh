#!/bin/bash
##############################################
## Author : Kai Keller, 2017                ##
## Version numbers to make the script work: ##
## --> pdftk - 2.02                         ##
## --> wkhtmltopdf 0.12.4 (with patched qt) ##
## --> Grip 4.4.0                           ##
##############################################

## GENERATE TITLE
#pdflatex title.tex
#pdflatex title.tex
## FILES/SECTIONS IN ORDER
sections=(Introduction Multilevel-Checkpointing Compilation API-Reference HDF5-Routines Fortran-API-Reference FTI-File-Format Configuration Configuration-Examples Examples Applications-integrated-with-FTI)
## REMOVE INTERNAL TOC IN SECTIONS
for ipre in ${sections[*]}; do
    sed '/^\[.*\]\(.*\)/d' $ipre.md > $ipre
done
sed '/^\[.*\]\(.*\)/d' Home.md > Home
## CONVERT FROM MARKDOWN TO HTML
grip --export --title=USER-MANUAL Home 
for i in ${sections[*]}; do grip --export $i; done
rm ${sections[*]} Home
## CONVERT FROM HTML TO PDF
wkhtmltopdf --disable-internal-links --disable-external-links Home.html Introduction.html Multilevel-Checkpointing.html Compilation.html API-Reference.html HDF5-Routines.html Fortran-API-Reference.html FTI-File-Format.html Configuration.html Configuration-Examples.html Examples.html Applications-integrated-with-FTI.html user-manual.pdf
rm *.html
#pdftk title.pdf body.pdf output manual.pdf
#rm body.pdf title.pdf title.aux title.out title.log
