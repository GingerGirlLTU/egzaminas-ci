#!/bin/bash


KLAIDA=0 

G=$(./kaina.sh 0)
if [[ "$G" == "0" ]]; then
  echo "[v] 0: $G" 
else 
  echo "[x] 0: laukta 0, gauta $G"
  KLAIDA=$((KLAIDA + 1)) 
fi 

G=$(./kaina.sh 30)
if [[ "$G" == "0" ]]; then
  echo "[v] 30: $G"
else     
  echo "[x] 30: laukta 0, gauta $G"
  KLAIDA=$((KLAIDA + 1))
fi

G=$(./kaina.sh 31)
if [[ "$G" == "2" ]]; then
  echo "[v] 31: $G" 
else 
  echo "[x] 31: laukta 2, gauta $G"
  KLAIDA=$((KLAIDA + 1)) 
fi

G=$(./kaina.sh 120) 
if [[ "$G" == "2" ]]; then
 echo "[v] 120: $G" 
else 
 echo "[x] 120: laukta 2, gauta $G"
 KLAIDA=$((KLAIDA + 1)) 
fi 

G=$(./kaina.sh 121)
if [[ "$G" == "5" ]]; then
 echo "[v] 121: $G"
else
 echo "[x] 121: laukta 5, gauta $G"
 KLAIDA=$((KLAIDA + 1))
fi

KODAS=0
./kaina.sh 2>/dev/null || KODAS=$?
if [[ $KODAS -eq 2 ]]; then
  echo "[v] be argumento: kodas $KODAS"
else
  echo "[x] be argumento: laukta 2, gauta $KODAS"
  KLAIDA=$((KLAIDA + 1))
fi

if [[ $KLAIDA -eq 0 ]]; then
  echo "Kainos patikros pavyko"
  exit 0
else
  exit 1
fi
