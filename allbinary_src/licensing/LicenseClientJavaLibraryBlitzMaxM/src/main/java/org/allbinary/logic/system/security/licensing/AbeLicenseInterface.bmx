' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses BasicArrayList LicenseType

Interface AbeLicenseInterface
    Method hasKey:Int()
    Method getKey:String(keyName:String)
    Method getLicenseId:String()
    Method getServers:BasicArrayList()
    Method getSpecial:String()
    Method getLicenseType:LicenseType()
    Method isValid:Int()
End Interface

Type AbeLicenseInterface_S
    Global jinst:AbeLicenseInterface_S

    Function jc:AbeLicenseInterface_S()
        If jinst = Null Then
            jinst = New AbeLicenseInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

