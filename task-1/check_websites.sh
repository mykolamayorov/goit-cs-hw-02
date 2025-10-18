#!/bin/bash

# Список вебсайтів для перевірки
websites=(
  "https://google.com"
  "https://facebook.com"
  "https://twitter.com"
)

# Ім'я файлу для логів
log_file="website_status.log"

# Очищення попереднього лог-файлу
> "$log_file"

# Перевірка кожного сайту
for site in "${websites[@]}"; do
  # Отримуємо HTTP статус-код (обробляємо редиректи)
  status_code=$(curl -s -o /dev/null -w "%{http_code}" -L "$site")

  if [ "$status_code" -eq 200 ]; then
    echo "<$site> is UP" | tee -a "$log_file"
  else
    echo "<$site> is DOWN" | tee -a "$log_file"
  fi
done

# Повідомлення про завершення
echo "Результати записано у файл логів: $log_file"