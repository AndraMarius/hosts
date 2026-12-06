
#!/bin/bash

cat /etc/hosts | while read ip nume rest
do
    if [[ -z "$ip" || "$ip" == \#* ]]; then
        continue
    fi

    rezultat=$(nslookup "$nume" 2>/dev/null | awk '/^Address: / {print $2}' | tail -n 1)

    if [[ -n "$rezultat" && "$rezultat" != "$ip" ]]; then
        echo "Bogus IP for $nume in /etc/hosts!"
    fi
done
