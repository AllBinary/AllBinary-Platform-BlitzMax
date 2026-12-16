' Generated Code Do Not Modify
' package javax.microedition.khronos.opengles
' juses GL10

Interface GL11 Extends GL10
End Interface

Type GL11_S
    Global jinst:GL11_S

    Function jc:GL11_S()
        If jinst = Null Then
            jinst = New GL11_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

