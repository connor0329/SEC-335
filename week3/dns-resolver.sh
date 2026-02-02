if [ $# -ne 2 ]; then 
   echo "Usage: dns-resolver.sh <IPrange> <DNSserver>"
fi

range=$1
dns=$2

for i in {1..254}; do 
   nslookup "$range.$i" "$dns" | grep "name"
done
