' Generated Code Do Not Modify
' package org.allbinary.business.context.configuration
' juses ContextConfigurationInterface LogUtil CommonStrings EmailServerConfigurationInterface EmailServerConfiguration HashMap

Type ContextConfiguration Extends JObject Implements ContextConfigurationInterface
    Field logUtil_t:LogUtil
    Field commonStrings_ContextConfiguration_t:CommonStrings
    Field emailServerConfigurationInterface_ContextConfiguration_t:EmailServerConfigurationInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ContextConfiguration()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_ContextConfiguration_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_ContextConfiguration:ContextConfiguration()
        Self.jfields_ContextConfiguration()
        Self.logUtil_t.putF(Self.commonStrings_ContextConfiguration_t.START, Self, "ContextConfiguration")
        Self.setEmailServerConfigurationInterface(jcast_ContextConfiguration_emailserverconfigurationinterface(New EmailServerConfiguration.jinit_EmailServerConfiguration()))
        Return Self
    End Method
    

    Method jinit_ContextConfiguration:ContextConfiguration(hashMap_l:HashMap)
        Self.jfields_ContextConfiguration()
        Self.logUtil_t.putF(Self.commonStrings_ContextConfiguration_t.START, Self, "ContextConfiguration(HashMap)")
        Self.setEmailServerConfigurationInterface(jcast_ContextConfiguration_emailserverconfigurationinterface(New EmailServerConfiguration.jinit_EmailServerConfiguration(hashMap_l)))
        Return Self
    End Method
    

    Method getEmailServerConfigurationInterface:EmailServerConfigurationInterface()
        Return Self.emailServerConfigurationInterface_ContextConfiguration_t
    End Method
    

    Method setEmailServerConfigurationInterface(emailServerConfigurationInterface_l:EmailServerConfigurationInterface)
        Self.emailServerConfigurationInterface_ContextConfiguration_t = emailServerConfigurationInterface_l
    End Method
End Type

Type ContextConfiguration_S
    Global jinst:ContextConfiguration_S

    Function jc:ContextConfiguration_S()
        If jinst = Null Then
            jinst = New ContextConfiguration_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_ContextConfiguration_emailserverconfigurationinterface:EmailServerConfigurationInterface(o:Object)
    Return EmailServerConfigurationInterface(o)
End Function

