if [ $# -ne 2 ]; then
  echo "Usage: bash portscanne2.sh <IPrange> <Port>"
  exit 1
fi

declare -A results

IPrange=$1
Port=$2

for i in {1..254}; do
   host="$IPrange.$i"
   timeout .1 bash -c "echo >/dev/tcp/$host/$Port" 2>/dev/null && 
     results[$host]="${results[$host]},$Port"
done

{
echo -e "IP\tPort"
for ip in "${!results[@]}"; do
   echo -e "$ip\t${results[$ip]#,}"
done
} | column -t
