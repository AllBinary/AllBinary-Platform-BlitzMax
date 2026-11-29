' Generated Code Do Not Modify
' package org.allbinary.logic.io
' juses Writer IOException

Type NullWriter Extends Writer

    Method jinit_NullWriter:NullWriter()
        Self.jinit_Writer()
        Return Self
    End Method
    

    Method write(c:Int)
    End Method
    

    Method write(cbuf:Int[], off:Int, len_:Int)
    End Method
    

    Method write(str:String)
    End Method
    

    Method write(str:String, off:Int, len_:Int)
    End Method
    

    Method flush()
    End Method
    

    Method close()
    End Method
End Type

Type NullWriter_S
    Global jinst:NullWriter_S
    Field NULL_WRITER:NullWriter

    Function jc:NullWriter_S()
        If jinst = Null Then
            jinst = New NullWriter_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_WRITER = New NullWriter.jinit_NullWriter()
    End Method
End Type

