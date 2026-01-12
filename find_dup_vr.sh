#!/bin/bash

LIST=`ls -d */`

for dirname in ./*/
do
  cd "$dirname"
  # find video files only
  for mp4name in ./*.mp4
  do
    filename="${mp4name%.*}"
    filename=${filename:2}
    lastchar=${filename:${#filename}-1}
    #echo $filename
    #echo $lastchar
    if [ $lastchar = 'R' ]
    then
      #echo $filename
      cnt=`find . -name $filename"[0-9].mp4" | wc -l`
      #echo $filename "->" $cnt
      if [ $cnt -gt 0 ]
      then
        echo $dirname
        #ls -l $filename*
        #ls -l "${dirname}"$filename*
        find . -name $filename"*"
      fi
    fi
  done
  cd ..
done
