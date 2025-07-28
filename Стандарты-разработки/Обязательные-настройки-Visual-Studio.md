[[_TOC_]]


# Настройка Visual Studio

Для автоматического исправления ошибок анализатора, необходимо выполнить следующие настройки **Visual Studio**

1. Включить запуск профиля очистки при сохранении (Средства → Параметры → Текстовый редактор → Очистка кода)  
![image.png](/.attachments/csharp/image-e4d396af-6b99-46a0-96bb-df73ad5bfffa.png)

1. Выбрать исправления в настройке профиля.  
![image.png](/.attachments/csharp/image-87a06537-25e6-4508-8d44-4f24ddc7106a.png)  
Проще всего это будет сделать, если сначала переместить все исправления во "Включенные"  
![image.png](/.attachments/image-d7d15daa-ddca-41d3-9595-18aa5e4afc26.png)  
И затем перемещать ненужные исправления в "Доступные"    
В "Доступных" должны остаться только перечисленные ниже исправления:  
![image.png](/.attachments/csharp/image-158278d9-8851-4a91-ad65-2fa4ed94b804.png) ![image.png](/.attachments/csharp/image-869a5133-6650-4fc7-bcd6-570455740e40.png)  
<span style="color: #FFA500;">Обратите внимание на похожие пункты:</span>  
✔️ Исправить предупреждения и ошибки анализатора, заданные в EditorConfig  
❌ Исправить все предупреждения и ошибки, заданные в EditorConfig

1. Если автоматическое исправление ошибок не работает, то может помочь восстановление **Visual Studio** <span style="color: #FFA500;">(использовать в крайнем случае, так как будут сброшены все настройки)</span>  
![image.png](/.attachments/csharp/image-62236526-ba09-4b3e-8b55-d81d45f6cfa4.png)


# CodeMaid

Для реорганизации кода, необходимо использовать расширение [CodeMaid](https://www.codemaid.net/)  
Для применения конфигурации, необходимо запустить **Visual Studio** без проекта и импортировать настройки [CodeMaid.config](/.attachments/csharp/CodeMaid.config)

![image.png](/.attachments/csharp/image-5278d215-d909-4bf0-9291-d440b22d4979.png)  
![image.png](/.attachments/csharp/image-f2d39837-7eae-49cc-9321-26da250fa42a.png)


# XAML Styler

Для автоматического форматирования xaml разметки, в проектах **WPF**, **WinAppSDK**, необходимо установить расширение XAML Styler
- [Visual Studio](https://marketplace.visualstudio.com/items?itemName=TeamXavalon.XAMLStyler2022) <span style="color: #FFA500;">Для установки, **Visual Studio** необходимо запустить от имени администратора</span>
- [Rider](https://plugins.jetbrains.com/plugin/14932-xaml-styler)