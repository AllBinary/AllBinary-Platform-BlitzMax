' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses AbeNoLicense AbeLicenseInterface

Type LicenseInterfaceSingleton Extends JObject

    Method jinit_LicenseInterfaceSingleton:LicenseInterfaceSingleton()
        Return Self
    End Method
End Type

Type LicenseInterfaceSingleton_S
    Global jinst:LicenseInterfaceSingleton_S
    Field licenseInterface:AbeLicenseInterface

    Function jc:LicenseInterfaceSingleton_S()
        If jinst = Null Then
            jinst = New LicenseInterfaceSingleton_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.licenseInterface = AbeNoLicense_S.getInstance()
    End Method
    

    Function getInstance:AbeLicenseInterface()
        Return LicenseInterfaceSingleton_S.jc().licenseInterface
    End Function
    

    Function init(licenseInterface:AbeLicenseInterface)
        If licenseInterface <> Null Then
            LicenseInterfaceSingleton_S.jc().licenseInterface = licenseInterface
        End If
    End Function
End Type

