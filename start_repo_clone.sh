# Клонируем репозиторий. Для проекта URL задаю жёстко. В другом случае разкомментировать строки ввода репозитория и присвоения url
# read -p "Введите URL репозитория (например, https://github.com/username/repo.git):" repo_url
#echo "Клонируется репозиторий"
#git clone "$repo_url"
git clone "git@github.com:uav818129-UAV/nginx.git"
# Проверяем результат
if [ $? -eq 0 ]; then
    echo "Клонирование прошло успешно"
else
    echo "Ошибка при клонировании"
fi	