#!/bin/bash

#Description: read BED file, select N lines for regions with the highest score (5th column), then redirect
# then, read new file , extract a list of highest score chromosomes, then redirect

#Usage: best_chromosomes_BED  <filename> <number of regions> 

sort -k5 -n -r "$1" | head -n ${2} | cut -f 1 | sort | uniq  >> best_chromosomes_${1} 
 
  
