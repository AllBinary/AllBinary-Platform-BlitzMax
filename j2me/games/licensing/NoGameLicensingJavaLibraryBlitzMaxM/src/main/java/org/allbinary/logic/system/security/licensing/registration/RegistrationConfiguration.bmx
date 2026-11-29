' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing.registration
' juses Exception StringMaker

Type RegistrationConfiguration Extends JObject
    Field registrationCode_RegistrationConfiguration:String
    Field NAME:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RegistrationConfiguration()
        Self.registrationCode_RegistrationConfiguration = "No Registration Code"
        Self.NAME = "registrationid"
    End Method
    

    Method jinit_RegistrationConfiguration:RegistrationConfiguration()
        Self.jfields_RegistrationConfiguration()
        Return Self
    End Method
    

    Method read()
    End Method
    

    Method write()
    End Method
    

    Method toString:String()
        Return New StringMaker.jinit_StringMaker().append("Registration Code: ").append(Self.getRegistrationCode()).toString()
    End Method
    

    Method setRegistrationCode(registrationCode:String)
        Self.registrationCode_RegistrationConfiguration = registrationCode
    End Method
    

    Method getRegistrationCode:String()
        Return Self.registrationCode_RegistrationConfiguration
    End Method
End Type

Type RegistrationConfiguration_S
    Global jinst:RegistrationConfiguration_S
    Field SINGLETON:RegistrationConfiguration

    Function jc:RegistrationConfiguration_S()
        If jinst = Null Then
            jinst = New RegistrationConfiguration_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New RegistrationConfiguration.jinit_RegistrationConfiguration()
    End Method
    

    Function getInstance:RegistrationConfiguration()
        Return RegistrationConfiguration_S.jc().SINGLETON
    End Function
End Type

