Set WshShell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
' Get the directory where this script is located
strPath = fso.GetParentFolderName(WScript.ScriptFullName)
' Run the batch file located in the same directory
WshShell.Run chr(34) & strPath & "\run_background.bat" & chr(34), 0
Set WshShell = Nothing