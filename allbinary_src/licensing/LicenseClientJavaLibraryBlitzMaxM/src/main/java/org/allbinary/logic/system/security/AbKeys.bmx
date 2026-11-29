' Generated Code Do Not Modify
' package org.allbinary.logic.system.security
' juses LogUtil AbeLicenseInterfaceFactory LicensingException Exception AbeClientInformationInterface

Type AbKeys Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbKeys()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_AbKeys:AbKeys()
        Self.jfields_AbKeys()
        Return Self
    End Method
    

    Method getKey:String(abeClientInformation:AbeClientInformationInterface, keyName:String)
        Try
            Self.logUtil_t.putF("Getting Key: " + keyName, Self, "getKey")
            If ((((keyName).Compare("DirectX 8") = 0) Or ((keyName).Compare("DirectX") = 0)) Or ((keyName).Compare("Low Level") = 0)) Or ((keyName).Compare("System Drivers") = 0) Then
                Return "Temp For Input Library"
            End If
            Return AbeLicenseInterfaceFactory_S.getInstance().getLicenseInstance(abeClientInformation).getKey(keyName)
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            Self.logUtil_t.put("Licensing Failure", Self, "getKey()", e)
            Throw New LicensingException.jinit_LicensingException("Unknown License Failure")
        End Try
        Return ""
    End Method
End Type

Type AbKeys_S
    Global jinst:AbKeys_S
    Field instance:AbKeys

    Function jc:AbKeys_S()
        If jinst = Null Then
            jinst = New AbKeys_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AbKeys.jinit_AbKeys()
    End Method
    

    Function getInstance:AbKeys()
        Return AbKeys_S.jc().instance
    End Function
End Type

