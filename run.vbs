Set WshShell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
scriptPath = WScript.ScriptFullName
scriptDir = fso.GetParentFolderName(scriptPath)
command = """" & scriptDir & "\\.venv\\Scripts\\python.exe"" -m streamlit run """ & scriptDir & "\\main.py"""
WshShell.Run command, 0, False
Set WshShell = Nothing
Set fso = Nothing