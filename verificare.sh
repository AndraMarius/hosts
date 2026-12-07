
#!/bin/bash

verifica_ip() {
    local nume="$1"
    local ip="$2"
    local dns="$3"

    rezultat=$(nslookup "$nume" "$dns" 2>/dev/null | awk '/^Address: / {print $2}' | tail -n 1)

    if [[ -n "$rezultat" && "$rezultat" != "$ip" ]]; then
        echo "Bogus IP for $nume in /etc/hosts!"
    fi
}

cat /etc/hosts | while read ip nume rest
do
    if [[ -z "$ip" || "$ip" == \#* ]]; then
        continue
    fi

    verifica_ip "$nume" "$ip" "8.8.8.8"
done
echo "Ghita Alessia"
