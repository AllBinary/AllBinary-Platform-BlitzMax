' Generated Code Do Not Modify
' package org.allbinary.logic.io
' juses InputStream FileInputStream FileNotFoundException IOException FileChannel

Type AbFileInputStream Extends InputStream
    Field fileInputStream_AbFileInputStream_t:FileInputStream
    

    Method jinit_AbFileInputStream:AbFileInputStream(fileInputStream_l:FileInputStream)
        Self.jinit_InputStream()
        Self.fileInputStream_AbFileInputStream_t = fileInputStream_l
        Return Self
    End Method
    

    Method mark(readlimit:Int)
        Self.fileInputStream_AbFileInputStream_t.mark(readlimit)
    End Method
    

    Method markSupported:Int()
        Return Self.fileInputStream_AbFileInputStream_t.markSupported()
    End Method
    

    Method reset()
        Self.fileInputStream_AbFileInputStream_t.reset()
    End Method
    

    Method available:Int()
        Return Self.fileInputStream_AbFileInputStream_t.available()
    End Method
    

    Method close()
        Self.fileInputStream_AbFileInputStream_t.close()
    End Method
    

    Method getChannel:FileChannel()
        Return Self.fileInputStream_AbFileInputStream_t.getChannel()
    End Method
    

    Method read:Int()
        Return Self.fileInputStream_AbFileInputStream_t.read()
    End Method
    

    Method read:Int(b:Int[])
        Return Self.fileInputStream_AbFileInputStream_t.read(b)
    End Method
    

    Method read:Int(buffer:Int[], offset:Int, count:Int)
        Return Self.fileInputStream_AbFileInputStream_t.read(buffer, offset, count)
    End Method
    

    Method skip:Long(n:Long)
        Return Self.fileInputStream_AbFileInputStream_t.skip(n)
    End Method
End Type

Type AbFileInputStream_S
    Global jinst:AbFileInputStream_S

    Function jc:AbFileInputStream_S()
        If jinst = Null Then
            jinst = New AbFileInputStream_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

