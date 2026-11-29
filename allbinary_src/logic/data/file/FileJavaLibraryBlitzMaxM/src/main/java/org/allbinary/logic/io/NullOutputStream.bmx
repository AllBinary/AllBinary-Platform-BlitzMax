' Generated Code Do Not Modify
' package org.allbinary.logic.io
' juses OutputStream IOException

Type NullOutputStream Extends OutputStream

    Method jinit_NullOutputStream:NullOutputStream()
        Self.jinit_OutputStream()
        Return Self
    End Method
    

    Method write(b:Int)
    End Method
    

    Method write(b:Int[], off:Int, len_:Int)
    End Method
    

    Method close()
    End Method
End Type

Type NullOutputStream_S
    Global jinst:NullOutputStream_S
    Field NULL_OUTPUT_STREAM:NullOutputStream

    Function jc:NullOutputStream_S()
        If jinst = Null Then
            jinst = New NullOutputStream_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_OUTPUT_STREAM = New NullOutputStream.jinit_NullOutputStream()
    End Method
End Type

