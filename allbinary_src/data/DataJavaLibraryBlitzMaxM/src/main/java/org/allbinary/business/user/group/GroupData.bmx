' Generated Code Do Not Modify
' package org.allbinary.business.user.group
' juses

Type GroupData Extends JObject
    

    Method jinit_GroupData:GroupData()
        Return Self
    End Method
End Type

Type GroupData_S
    Global jinst:GroupData_S
    Field NAME:String

    Function jc:GroupData_S()
        If jinst = Null Then
            jinst = New GroupData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "GROUP_NAME"
    End Method
End Type

