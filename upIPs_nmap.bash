sudo nmap -sn 10.0.5.2-50 | grep "Nmap scan" | awk '{print $5}' > sweep3.txt
