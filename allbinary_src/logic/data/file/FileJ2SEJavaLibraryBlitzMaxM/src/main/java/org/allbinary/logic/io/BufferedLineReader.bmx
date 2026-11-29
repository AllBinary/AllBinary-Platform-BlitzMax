' Generated Code Do Not Modify
' package org.allbinary.logic.io
' juses BufferedReader FileReader AbFileNativeUtil AbFile Exception

Type BufferedLineReader Extends JObject
    Field tmpIn_BufferedLineReader:BufferedReader
    

    Method jinit_BufferedLineReader:BufferedLineReader(file:AbFile)
        Self.tmpIn_BufferedLineReader = New BufferedReader.jinit_BufferedReader(New FileReader.jinit_FileReader(AbFileNativeUtil_S.get(file)))
        Return Self
    End Method
    

    Method readUpToLines(readAheadIndex:Long)
    End Method
    

    Method readLine:String()
        Return Self.tmpIn_BufferedLineReader.readLine()
    End Method
    

    Method ready:Int()
        Return Self.tmpIn_BufferedLineReader.ready()
    End Method
    

    Method getSize:Long()
        Return 0:Long
    End Method
    

    Method getCurrent:Int()
        Return 0
    End Method
End Type

Type BufferedLineReader_S
    Global jinst:BufferedLineReader_S

    Function jc:BufferedLineReader_S()
        If jinst = Null Then
            jinst = New BufferedLineReader_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

