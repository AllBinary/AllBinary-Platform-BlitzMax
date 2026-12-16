' Generated Code Do Not Modify
' package javax.microedition.khronos.opengles
' juses GL

Interface GL10 Extends GL
End Interface

Type GL10_S
    Global jinst:GL10_S

    Function jc:GL10_S()
        If jinst = Null Then
            jinst = New GL10_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

