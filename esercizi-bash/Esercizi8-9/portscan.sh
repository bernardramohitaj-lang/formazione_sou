#!/usr/bin/env bash

# PORTSCANNER: Supponiamo di avere 2 VM sul vostro laptop che riescano a "vedersi" lato rete. Scrivere uno script Bash 
# che si comporti come un "port scanner" per capire quali porte TCP sono in ascolto sull'altra VM. E' richiesto di farlo 
# tramite un ciclo che invochi il comando nc (NetCat) e non usando l'apposita feature di tale comando. E' inoltre gradita
# la customizzazione dell'ip/host target e del range di porte da linea di comando tramite argomenti e relativa sanificazione dell'input.


# Uso: ./portscan.sh <host|ip> <porta_iniziale> <porta_finale>

# 1. Argomenti
if [[ $# -ne 3 ]]; then
    echo "Uso: $0 <host|ip> <porta_iniziale> <porta_finale>" >&2
    exit 1
fi
HOST=$1
START=$2
END=$3

# 2. Host
OCT='(25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9]?[0-9])'
IPV4="^(${OCT}\.){3}${OCT}$"
NOME='^[A-Za-z0-9]([A-Za-z0-9.-]*[A-Za-z0-9])?$'
if ! [[ $HOST =~ $IPV4 ]] && ! [[ $HOST =~ $NOME ]]; then
    echo "Errore: host non valido: '$HOST'" >&2
    exit 2
fi

# 3. Porte
for P in "$START" "$END"; do
    if ! [[ $P =~ ^[1-9][0-9]{0,4}$ ]] || (( P > 65535 )); then
        echo "Errore: porta non valida: '$P' (ammesso 1-65535)" >&2
        exit 3
    fi
done

# 4. Coerenza
if (( START > END )); then
    echo "Errore: porta iniziale ($START) maggiore della finale ($END)" >&2
    exit 4
fi

# 5. Scansione
echo "Scansione di $HOST, porte $START-$END..."
for (( PORT = START; PORT <= END; PORT++ )); do
    if echo -n | nc -w 1 "$HOST" "$PORT" >/dev/null 2>&1; then
        echo "Porta $PORT aperta"
    fi
done
echo "Fatto."