#!/bin/bash
# katalog do monitorowania
DIR="$1" 
# //nazwa pliku logow 
LOG="report.log" 
# licznik
DELETED=0

# 
SAFE=0 

# Ctrl+C
trap 'echo "Koniec. Usunięto: $DELETED"; exit 0' SIGINT

# SIGUSR1
trap 'if [ "$SAFE" -eq 0 ]; then SAFE=1; echo "SAFE ON"; else SAFE=0; echo "SAFE OFF"; fi' SIGUSR1 
# np. ctrl+c

while true; do
# liczenie plików
  COUNT=$(find "$DIR" -maxdepth 1 -type f | wc -l) 


# czy w katalogu jets wiecej niz 5 plikow
  if [ "$COUNT" -gt 5 ]; then
    if [ "$SAFE" -eq 1 ]; then
    # plikow jest za duzo ale jestem wtrybie bezpiecznym - nie usuwa tylko zapisuje
      echo "SAFE: jest $COUNT plików, nie usuwam"
    else
      OLDEST=$(ls -1t "$DIR" | tail -n 1)     # najstarszy = ostatni z listy sortowanej po czasie
      rm "$DIR/$OLDEST"
      DELETED=$((DELETED+1))
      echo "[$(date)] Usunięto: $OLDEST" >> "$LOG"
      echo "Usunięto: $OLDEST"
    fi
  fi

# program czeka 2 sekundy
  sleep 2
done


# Jeśli jest więcej niż 5 → sprawdza SAFE

# jeśli SAFE = 1 → nie usuwa

# jeśli SAFE = 0 → usuwa najstarszy plik




# ./poprawa1.sh /sciezka/do/katalogu
# pgrep -f poprawa1.sh
# kill -USR1 1234


# chmod +x poprawa1.sh
# ./poprawa1.sh /home/monika/Dokumenty


# w innym terminalu 
# pgrep -f poprawa1.sh
# kill -USR1 PID