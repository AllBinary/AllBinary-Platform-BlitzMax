' Generated Code Do Not Modify
' package admin.taghelpers
' juses BasicTableInterface ModifyTableInterface

Interface TableInterface Extends BasicTableInterface, ModifyTableInterface
End Interface

Type TableInterface_S
    Global jinst:TableInterface_S

    Function jc:TableInterface_S()
        If jinst = Null Then
            jinst = New TableInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

