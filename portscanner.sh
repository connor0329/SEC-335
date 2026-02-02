if [ $# -ne 2 ]; then 
  echo "Usage: bash portscanner.sh <hostfile> <portfile>"
fi

declare -A results 
 
hostfile=$1
portfile=$2
for host in $(cat $hostfile); do 
  for port in $(cat $portfile); do 
    timeout .1 bash -c "echo >/dev/tcp/$host/$port" 2>/dev/null && 
      results[$host]="${results[$host]},$port"  
  done
done

{
echo -e "IP\tPort"
for ip in "${!results[@]}"; do 
  echo -e "$ip\t${results[$ip]#,}"
done
} | column -t 
