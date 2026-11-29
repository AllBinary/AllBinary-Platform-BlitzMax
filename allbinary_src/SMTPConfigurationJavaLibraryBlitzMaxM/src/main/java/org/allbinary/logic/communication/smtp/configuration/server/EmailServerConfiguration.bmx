' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.configuration.server
' juses EmailServerConfigurationInterface LogUtil LogConfigTypes LogConfigTypeFactory CommonStrings StringUtil EmailServerConfigurationData HashMap

Type EmailServerConfiguration Extends JObject Implements EmailServerConfigurationInterface
    Field logUtil_t:LogUtil
    Field accountName_EmailServerConfiguration:String
    Field password_EmailServerConfiguration:String
    Field smtpServer_EmailServerConfiguration:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_EmailServerConfiguration()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_EmailServerConfiguration:EmailServerConfiguration()
        Self.jfields_EmailServerConfiguration()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.putF(commonStrings_l.START, Self, commonStrings_l.CONSTRUCTOR)
        End If
        Self.setSmtpServer(StringUtil_S.getInstance().EMPTY_STRING)
        Return Self
    End Method
    

    Method jinit_EmailServerConfiguration:EmailServerConfiguration(hashMap_l:HashMap)
        Self.jfields_EmailServerConfiguration()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.putF(commonStrings_l.START, Self, "EmailServerConfiguration(HashMap)")
        End If
        Self.setAccountName(String(hashMap_l.get(EmailServerConfigurationData_S.jc().ACCOUNT)))
        Self.setPassword(String(hashMap_l.get(EmailServerConfigurationData_S.jc().PASSWORD)))
        Self.setSmtpServer(String(hashMap_l.get(EmailServerConfigurationData_S.jc().SERVER)))
        Self.log()
        Return Self
    End Method
    

    Method jinit_EmailServerConfiguration:EmailServerConfiguration(account:String, password:String, server:String)
        Self.jfields_EmailServerConfiguration()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.putF(commonStrings_l.START, Self, "EmailServerConfiguration(HashMap)")
        End If
        Self.setAccountName(account)
        Self.setPassword(password)
        Self.setSmtpServer(server)
        Self.log()
        Return Self
    End Method
    

    Method setSmtpServer(value:String)
        Self.smtpServer_EmailServerConfiguration = value
    End Method
    

    Method getSmtpServer:String()
        Return Self.smtpServer_EmailServerConfiguration
    End Method
    

    Method getAccountName:String()
        Return Self.accountName_EmailServerConfiguration
    End Method
    

    Method setAccountName(accountName:String)
        Self.accountName_EmailServerConfiguration = accountName
    End Method
    

    Method getPassword:String()
        Return Self.password_EmailServerConfiguration
    End Method
    

    Method setPassword(password:String)
        Self.password_EmailServerConfiguration = password
    End Method
    

    Method log()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
            Self.logUtil_t.putF(Self.toString(), Self, "EmailServerConfiguration")
        End If
    End Method
    

    Method toString:String()
        Return (((((("Email Server Configuration:~n" + "Smtp Server: ~n") + Self.getSmtpServer()) + "~nAccount Name: ") + Self.getAccountName()) + "~nPassword: ") + Self.getPassword())
    End Method
End Type

Type EmailServerConfiguration_S
    Global jinst:EmailServerConfiguration_S

    Function jc:EmailServerConfiguration_S()
        If jinst = Null Then
            jinst = New EmailServerConfiguration_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

