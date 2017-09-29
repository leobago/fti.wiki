#!/bin/bash
##############################################
## Author : Kai Keller, 2017                ##
## Version numbers to make the script work: ##
## --> pdftk - 2.02                         ##
## --> wkhtmltopdf 0.12.4 (with patched qt) ##
## --> Grip 4.4.0                           ##
##############################################

## GENERATE TITLE
pdflatex title.tex
pdflatex title.tex
## FILES/SECTIONS IN ORDER
sections=(Home Multilevel-Checkpointing Compilation API-Reference Configuration Configuration-Examples Examples)
## REMOVE INTERNAL TOC IN SECTIONS
for ipre in ${sections[*]}; do
    sed '/^\[.*\]\(.*\)/d' $ipre.md > $ipre
done
## CONVERT FROM MARKDOWN TO HTML
for i in ${sections[*]}; do grip --user kellekai --pass Lord1!Key --export $i; done
rm ${sections[*]}
## CONVERT FROM HTML TO PDF
wkhtmltopdf toc --xsl-style-sheet toc.xls --disable-external-links Home.html Multilevel-Checkpointing.html Compilation.html API-Reference.html Configuration.html Configuration-Examples.html Examples.html body.pdf
rm *.html
pdftk title.pdf body.pdf output manual.pdf
rm body.pdf title.pdf title.aux title.out title.log
