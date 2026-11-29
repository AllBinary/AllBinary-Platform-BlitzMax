' Generated Code Do Not Modify
' package org.allbinary.logic.io
' juses OutputStream FileOutputStream AbFileNativeUtil AbFile FileNotFoundException IOException FileChannel

Type AbFileOutputStream Extends OutputStream
    Field fileOutputStream_AbFileOutputStream_t:FileOutputStream
    

    Method jinit_AbFileOutputStream:AbFileOutputStream(fileOutputStream_l:FileOutputStream)
        Self.jinit_OutputStream()
        Self.fileOutputStream_AbFileOutputStream_t = fileOutputStream_l
        Return Self
    End Method
    

    Method close()
        Self.fileOutputStream_AbFileOutputStream_t.close()
    End Method
    

    Method getChannel:FileChannel()
        Return Self.fileOutputStream_AbFileOutputStream_t.getChannel()
    End Method
    

    Method write(buffer:Int[])
        Self.fileOutputStream_AbFileOutputStream_t.write(buffer)
    End Method
    

    Method write(buffer:Int[], offset:Int, count:Int)
        Self.fileOutputStream_AbFileOutputStream_t.write(buffer, offset, count)
    End Method
    

    Method write(b:Int)
        Self.fileOutputStream_AbFileOutputStream_t.write(b)
    End Method
End Type

Type AbFileOutputStream_S
    Global jinst:AbFileOutputStream_S

    Function jc:AbFileOutputStream_S()
        If jinst = Null Then
            jinst = New AbFileOutputStream_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createFromAbFile:AbFileOutputStream(file:AbFile)
        Return New AbFileOutputStream.jinit_AbFileOutputStream(New FileOutputStream.jinit_FileOutputStream(AbFileNativeUtil_S.get(file)))
    End Function
    

    Function createFromAbFileAppend:AbFileOutputStream(file:AbFile, append:Int)
        Return New AbFileOutputStream.jinit_AbFileOutputStream(New FileOutputStream.jinit_FileOutputStream(file.getPath()))
    End Function
    

    Function createFromFilePath:AbFileOutputStream(name:String)
        Return New AbFileOutputStream.jinit_AbFileOutputStream(New FileOutputStream.jinit_FileOutputStream(name))
    End Function
    

    Function createFromFilePathAppend:AbFileOutputStream(name:String, append:Int)
        Return New AbFileOutputStream.jinit_AbFileOutputStream(New FileOutputStream.jinit_FileOutputStream(name))
    End Function
End Type

