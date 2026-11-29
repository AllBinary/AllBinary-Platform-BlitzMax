' Generated Code Do Not Modify
' package javax.microedition.khronos.opengles
' juses

Interface GL11Ext Extends GL
End Interface

Type GL11Ext_S
    Global jinst:GL11Ext_S

    Function jc:GL11Ext_S()
        If jinst = Null Then
            jinst = New GL11Ext_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

