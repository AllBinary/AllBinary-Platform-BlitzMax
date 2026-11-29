' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses

Type LicenseType Extends JObject
    Field name_LicenseType:String
    

    Method jinit_LicenseType:LicenseType(name:String)
        Self.setName(name)
        Return Self
    End Method
    

    Method setName(name:String)
        Self.name_LicenseType = name
    End Method
    

    Method getName:String()
        Return Self.name_LicenseType
    End Method
End Type

Type LicenseType_S
    Global jinst:LicenseType_S

    Function jc:LicenseType_S()
        If jinst = Null Then
            jinst = New LicenseType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

