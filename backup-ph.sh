#!/bin/bash

OWNER=Shin
SERVER=nas
DIR=../../Photo
PORT=22

THISYEAR=$(date +%Y)
LASTYEAR=$THISYEAR
THISMONTH=$(date +%m)
#THISMONTH=02
if [ `expr $THISMONTH` -eq 1 ]; then
  LASTMONTH=12
  LASTYEAR=$(expr $THISYEAR - 1)
else 
  LASTMONTH=$(expr $THISMONTH - 1)
fi
if [ `expr $LASTMONTH` -lt 10 ]; then
  LASTMONTH=0$LASTMONTH
fi
echo THISYEAR=$THISYEAR
echo LASTYEAR=$LASTYEAR
echo THISMONTH=$THISMONTH
echo LASTMONTH=$LASTMONTH
#exit 0

DEST="${DIR}/${OWNER}/${LASTYEAR}/${LASTMONTH}"
echo $DEST
ssh -p $PORT $SERVER "mkdir -p ${DEST}"
find storage/dcim/Camera/ -type f -newermt "${LASTYEAR}-${LASTMONTH}-01" ! -newermt "${THISYEAR}-${THISMONTH}-01" | grep -v trashed > files.tmp
while read file; do scp -P $PORT $file "${SERVER}:~/${DEST}/"; done < files.tmp

if [ $SERVER == "cent" ]; then
  ssh $SERVER "sudo chmod o+rw -R ${DEST} | sudo chown nobody:nobody -R ${DEST}"
fi

exit 0
