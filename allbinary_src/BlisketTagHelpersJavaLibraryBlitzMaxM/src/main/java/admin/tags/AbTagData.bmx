' Generated Code Do Not Modify
' package admin.tags
' juses

Type AbTagData Extends JObject
    

    Method jinit_AbTagData:AbTagData()
        Return Self
    End Method
End Type

Type AbTagData_S
    Global jinst:AbTagData_S
    Field PARENT:String

    Function jc:AbTagData_S()
        If jinst = Null Then
            jinst = New AbTagData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.PARENT = "TAG_PARENT"
    End Method
End Type

