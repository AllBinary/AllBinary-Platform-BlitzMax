' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses AbeLicenseInterface BasicArrayListD BasicArrayList StringUtil LicenseTypeFactory LicenseType

Type AbeNoLicense Extends JObject Implements AbeLicenseInterface
    Field serverVector:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbeNoLicense()
        Self.serverVector = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_AbeNoLicense:AbeNoLicense()
        Self.jfields_AbeNoLicense()
        Return Self
    End Method
    

    Method hasKey:Int()
        Return False
    End Method
    

    Method getKey:String(keyName:String)
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method getLicenseId:String()
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method getSpecial:String()
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method getServers:BasicArrayList()
        Return Self.serverVector
    End Method
    

    Method isValid:Int()
        Return False
    End Method
    

    Method getLicenseType:LicenseType()
        Return LicenseTypeFactory_S.getInstance().UNKNOWN
    End Method
End Type

Type AbeNoLicense_S
    Global jinst:AbeNoLicense_S
    Field abeNoLicense_t:AbeNoLicense

    Function jc:AbeNoLicense_S()
        If jinst = Null Then
            jinst = New AbeNoLicense_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.abeNoLicense_t = New AbeNoLicense.jinit_AbeNoLicense()
    End Method
    

    Function getInstance:AbeNoLicense()
        Return AbeNoLicense_S.jc().abeNoLicense_t
    End Function
End Type

