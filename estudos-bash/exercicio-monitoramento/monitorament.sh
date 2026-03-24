while true; do
cpu=$(top -bn1 -d 0.01 | grep "Cpu(s)" |  tail -n 1 | awk '{print 100 - $8}')
echo $cpu

if [ $(echo "$cpu >= 80" | bc) -eq 1 ]; then
    echo "Alerta: Uso de CPU alto - $cpu%"
    arquivo="alerta_cpu_$(date +%Y-%m-%d)-$(date +%H-%M).txt"
    touch "$arquivo"
   echo "Alerta de CPU: $cpu% data: $(date) processos: $(ps -eo pid,ppid,cmd,%cpu --sort=-%cpu | head -n 10)" >> "$arquivo"
else
    echo "Uso de CPU normal - $cpu%"
fi  
sleep 5
done