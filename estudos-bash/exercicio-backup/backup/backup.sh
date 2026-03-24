
if ! command -v zip &> /dev/null; then
    echo "Comando não instalado. Instalando zip..."
    sudo apt-get install zip
else 
    echo "Comando zip já instalado."
fi

touch backup-$(date +'%Y-%m-%d').log

echo "Iniciando backup..." >> backup-$(date +'%Y-%m-%d').log

echo "Backup realizado: $(date +'%d de %B de %Y, as %H:%M')" >> backup-$(date +'%Y-%m-%d').log

zip backup-$(date +'%Y-%m-%d').zip backup-$(date +'%Y-%m-%d').log

today_date=$(date +'%Y-%m-%d')

for file in *.log; do
    [ -e  "$file" ] || continue

    data=$(date -r ""$file"" +'%Y-%m-%d')
    if [[ "$data" < "$today_date" ]]; then
        echo "$file foi criado/modificado hoje"
        rm "$file"
        echo "$file foi removido" >> backup-$(date +'%Y-%m-%d').log
    fi
done
