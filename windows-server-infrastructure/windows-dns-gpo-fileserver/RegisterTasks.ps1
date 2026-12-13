$dir = "\\lubek.techno\SYSVOL\lubek.techno\scripts"
�� = ������ − ����ℎ�������������������������������� − ��������������"������������ℎ������. ������" − ����������������" − ������������������ − dir\WeeklyUpdate.ps1`""
$t = New-ScheduledTaskTrigger -Weekly -DaysOfWeek Sunday -At 3:00AM
Register-ScheduledTask -TaskName "WeeklyUpdate" -Action $a -Trigger $t -User "SYSTEM" -RunLevel Highest -Force
�� = ������ − ����ℎ�������������������������������� − ��������������"������������ℎ������. ������" − ����������������" − ������������������ − dir\DailyBackup.ps1`""
$t = New-ScheduledTaskTrigger -Daily -At 12:00PM
$p = New-ScheduledTaskPrincipal -GroupId "BUILTIN\Users" -RunLevel Limited Register-ScheduledTask -TaskName "DailyBackup" -Action $a -Trigger $t -Principal $p -Force
