' Generated Code Do Not Modify
' package org.allbinary.bundle.logic.system.loader
' juses ServiceFactory LogUtil CommonStrings CryptService Bundle ServiceRegistration

Type CryptServiceFactory Extends JObject Implements ServiceFactory
    Field logUtil_t:LogUtil
    Field commonStrings_CryptServiceFactory_t:CommonStrings
    Field cryptService_CryptServiceFactory_t:CryptService

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CryptServiceFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_CryptServiceFactory_t = CommonStrings_S.getInstance()
        Self.cryptService_CryptServiceFactory_t = New CryptService.jinit_CryptService()
    End Method
    

    Method jinit_CryptServiceFactory:CryptServiceFactory()
        Self.jfields_CryptServiceFactory()
        Return Self
    End Method
    

    Method getService:Object(bundle_l:Bundle, registration:ServiceRegistration)
        Self.logUtil_t.putF(Self.commonStrings_CryptServiceFactory_t.START, Self, "getService")
        Return Self.cryptService_CryptServiceFactory_t
    End Method
    

    Method ungetService(bundle_l:Bundle, registration:ServiceRegistration, service:Object)
    End Method
End Type

Type CryptServiceFactory_S
    Global jinst:CryptServiceFactory_S

    Function jc:CryptServiceFactory_S()
        If jinst = Null Then
            jinst = New CryptServiceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

