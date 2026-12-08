Set fso = CreateObject("Scripting.FileSystemObject")
Set shell = CreateObject("WScript.Shell")
appDir = fso.GetParentFolderName(WScript.ScriptFullName)

pyw = appDir & "\.venv\Scripts\pythonw.exe"
If Not fso.FileExists(pyw) Then
    pyw = "pythonw.exe"
End If

args = ""
For Each arg In WScript.Arguments
    args = args & " """ & Replace(arg, """", """""") & """"
Next

cmd = """" & pyw & """ """ & appDir & "\ephemeral_pad.py""" & args
shell.Run cmd, 0, False
