' Generated Code Do Not Modify
' package admin.taghelpers
' juses Exception

Interface ModifyTableInterface
    Method insert:String()
    Method delete_:String()
    Method update:String()
End Interface

Type ModifyTableInterface_S
    Global jinst:ModifyTableInterface_S

    Function jc:ModifyTableInterface_S()
        If jinst = Null Then
            jinst = New ModifyTableInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

