Set WshShell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")

' 1. Automatically get the exact folder where this VBS is currently located
scriptDir = fso.GetParentFolderName(WScript.ScriptFullName)
Set folder = fso.GetFolder(scriptDir)

' 2. Find the first .txt or .py file inside that same folder
filePath = ""
For Each file In folder.Files
    If LCase(fso.GetExtensionName(file.Name)) = "txt" Then
        filePath = file.Path
        Exit For
    End If
Next

' 3. Use double quotes (Chr(34)) inside open() so apostrophes in folder names don't break it
If filePath <> "" Then
    cleanPath = Replace(filePath, "\", "/")
    pyCommand = "exec(open(" & Chr(34) & cleanPath & Chr(34) & ").read())"
    
    ' Copy cleanly to clipboard using Windows built-in clip.exe
    Set clip = WshShell.Exec("cmd.exe /c clip")
    clip.StdIn.Write pyCommand
    clip.StdIn.Close
    
    ' Open Python interactive terminal
    WshShell.Run "python.exe"
    
    ' Wait 1.5 seconds for Windows Terminal to open and focus
    WScript.Sleep 1500
    
    ' Paste (Ctrl + V) and press Enter (~)
    WshShell.SendKeys "^v"
    WScript.Sleep 200
    WshShell.SendKeys "~"
Else
    MsgBox "No .txt file found in: " & scriptDir, vbCritical, "Error"
End If
