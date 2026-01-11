#!/bin/bash

# Создаём структуру проекта task с вложенными директориями
mkdir -p task/dir1 task/dir2 task/dir3/dir4

# изменяем текущую директорию на task
cd task

# создаём пустой файл task/dir2/empty
touch dir2/empty

# создаём файл task/dir2/hello.sh с содержанием
echo '#!/bin/bash' > dir2/hello.sh
echo 'echo "$1, привет!"' >> dir2/hello.sh

# устанавливаем для task/dir2/hello.sh права rwxrw-r--
chmod 764 dir2/hello.sh

# сохраняем список файлов task/dir2 в task/dir2/list.txt
ls dir2 > dir2/list.txt

# копируем содержимое каталога task/dir2 в каталог task/dir3/dir4
cp -r dir2/. dir3/dir4/

# записываем в task/dir1/summary.txt список файлов с расширением *.txt находящихся в task, включая поддиректории
find . -name "*.txt" | sort > dir1/summary.txt

# выводим содержимое файла task/dir1/summary.txt
cat dir1/summary.txt

# выводим содержимое файла task/dir2/list.txt
cat dir2/list.txt

# выполняем скрипт task/dir2/hello.sh с аргументом "Всем студентам"
./dir2/hello.sh "Всем студентам"

# выводим содержимое файла task/dir1/summary.txt
cat dir1/summary.txt

# переходим в родительскую директорию
cd ..

# удаляем каталог task со всем содержимым
rm -rf task
