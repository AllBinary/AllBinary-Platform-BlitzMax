' Generated Code Do Not Modify
' package org.allbinary.logic.io
' juses DataInputStream InputStream

Type AbDataInputStream Extends DataInputStream
    

    Method jinit_AbDataInputStream:AbDataInputStream(out:InputStream)
        Self.jinit_DataInputStream(out)
        Return Self
    End Method
End Type

Type AbDataInputStream_S
    Global jinst:AbDataInputStream_S

    Function jc:AbDataInputStream_S()
        If jinst = Null Then
            jinst = New AbDataInputStream_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

