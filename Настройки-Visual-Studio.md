# Visual Studio

Для автоматического исправления ошибок анализатора, необходимо выполнить следующие настройки **Visual Studio**

1. Включить запуск профиля очистки при сохранении (Средства → Параметры → Текстовый редактор → Очистка кода)  
<img width="764" height="434" alt="image" src="https://github.com/user-attachments/assets/3bbace22-aebd-4bce-a51e-1f9018fbbf80" />

2. Выбрать исправления в настройке профиля  
<img width="772" height="193" alt="image" src="https://github.com/user-attachments/assets/8395e01a-3e68-4325-a118-73e8813a494b" />

Проще всего это будет сделать, если сначала переместить все исправления во "Включенные"  
И затем перемещать ненужные исправления в "Доступные"  
<img width="681" height="354" alt="image" src="https://github.com/user-attachments/assets/edbe6b56-1440-40ff-9d75-a6cdcc5b1def" />
  
В "Доступных" должны остаться только перечисленные ниже исправления (показан пример для **ru** и **en** версий):  
<img width="508" height="412" alt="image" src="https://github.com/user-attachments/assets/c42c8f11-a37e-4d07-a0e6-0a230755b45b" />
<img width="327" height="412" alt="image" src="https://github.com/user-attachments/assets/da99bc30-a641-4c2e-8f7a-01c400dae7d8" />

Обратите внимание на похожие пункты:  
✔️ (необходимо включить) Исправить предупреждения и ошибки анализатора, заданные в EditorConfig  
❌ (оставить в доступных) Исправить все предупреждения и ошибки, заданные в EditorConfig

3. Если автоматическое исправление ошибок не работает, то может помочь восстановление **Visual Studio**  
(использовать в крайнем случае, так как будут сброшены все настройки)  


# CodeMaid

Для реорганизации кода, необходимо использовать расширение [CodeMaid](https://www.codemaid.net/)  
Для применения конфигурации, необходимо запустить **Visual Studio** без проекта и импортировать настройки [CodeMaid.config](https://github.com/farymacomposer/webapp/wiki/CodeMaid.config)

<img width="588" height="137" alt="image" src="https://github.com/user-attachments/assets/aba2f8ba-2a26-4f28-bc30-45abeba7c34a" />  
<img width="761" height="473" alt="image" src="https://github.com/user-attachments/assets/18bf4e6f-8bda-4ed7-94a7-f43b689fce2e" />