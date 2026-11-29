' Generated Code Do Not Modify
' package org.allbinary.logic.io
' juses Closeable IOException

Type NullCloseable Extends JObject Implements Closeable

    Method jinit_NullCloseable:NullCloseable()
        Return Self
    End Method
    

    Method close()
    End Method
End Type

Type NullCloseable_S
    Global jinst:NullCloseable_S
    Field NULL_CLOSEABLE:NullCloseable

    Function jc:NullCloseable_S()
        If jinst = Null Then
            jinst = New NullCloseable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_CLOSEABLE = New NullCloseable.jinit_NullCloseable()
    End Method
End Type

