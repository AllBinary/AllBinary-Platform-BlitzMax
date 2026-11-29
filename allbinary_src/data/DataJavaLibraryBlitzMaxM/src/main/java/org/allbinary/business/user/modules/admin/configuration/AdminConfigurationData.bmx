' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin.configuration
' juses

Type AdminConfigurationData Extends JObject

    Method jinit_AdminConfigurationData:AdminConfigurationData()
        Return Self
    End Method
End Type

Type AdminConfigurationData_S
    Global jinst:AdminConfigurationData_S
    Field CONTEXTNAME:String

    Function jc:AdminConfigurationData_S()
        If jinst = Null Then
            jinst = New AdminConfigurationData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CONTEXTNAME = "Admin"
    End Method
End Type

