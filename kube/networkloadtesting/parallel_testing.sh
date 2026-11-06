for i in {1..10}; do 
  curl -s -o /dev/null http://<external-ip> & 
done; wait
