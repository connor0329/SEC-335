for i in {2..50}
do
   ping 10.0.5.$i -c 1 -W 1 | grep "64 bytes from" | awk '{print $4}' | cut -d ':' -f 1 >> sweep.txt 

done
