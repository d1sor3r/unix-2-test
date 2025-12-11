#!/bin/sh

CONTAINER_ID=$(cat /proc/sys/kernel/random/uuid | cut -c1-8)

CNT=1

while true; do
 sleep 1

 flock /shared/lockfile sh -c '
  i=1
  while true; do
   NAME=$(printf "%03d" "$i")

   if [ ! -f "/shared/$NAME" ]; then
    touch "/shared/$NAME"
    echo "$NAME" > /shared/.tmpname
    break
   fi

   i=$((i+1))
  done
 '

 NAME=$(cat /shared/.tmpname)
 rm /shared/.tmpname

 echo "$CONTAINER_ID $CNT" > "/shared/$NAME"
 CNT=$((CNT+1))

 sleep 1

 rm "/shared/$NAME"
done
