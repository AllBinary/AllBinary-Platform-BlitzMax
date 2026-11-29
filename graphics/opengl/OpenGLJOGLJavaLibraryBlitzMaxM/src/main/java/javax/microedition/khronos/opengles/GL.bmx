' Generated Code Do Not Modify
' package javax.microedition.khronos.opengles
' juses

Interface GL
End Interface

Type GL_S
    Global jinst:GL_S

    Function jc:GL_S()
        If jinst = Null Then
            jinst = New GL_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

