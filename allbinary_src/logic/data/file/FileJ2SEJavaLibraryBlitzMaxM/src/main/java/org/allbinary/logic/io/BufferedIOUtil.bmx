' Generated Code Do Not Modify
' package org.allbinary.logic.io
' juses StringUtil BufferedWriter FileWriter AbFileNativeUtil BufferedReader FileReader AbFile Exception

Type BufferedIOUtil Extends JObject

    Method jinit_BufferedIOUtil:BufferedIOUtil()
        Return Self
    End Method
End Type

Type BufferedIOUtil_S
    Global jinst:BufferedIOUtil_S

    Function jc:BufferedIOUtil_S()
        If jinst = Null Then
            jinst = New BufferedIOUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function copy(backupFile:AbFile, backupFileBak:AbFile)
        Local line:String = StringUtil_S.getInstance().EMPTY_STRING
        Local tmpOut:BufferedWriter = New BufferedWriter.jinit_BufferedWriter(New FileWriter.jinit_FileWriter(AbFileNativeUtil_S.get(backupFileBak)))
        Local tmpIn:BufferedReader = New BufferedReader.jinit_BufferedReader(New FileReader.jinit_FileReader(AbFileNativeUtil_S.get(backupFile)))
        #jl1
        While tmpIn.ready()
            line = tmpIn.readLine()
            tmpOut.write(line, 0, (line).Length)
            tmpOut.newLine()
        Wend
        tmpOut.flush()
    End Function
End Type

