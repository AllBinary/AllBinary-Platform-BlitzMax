' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.configuration.user
' juses UserEmailConfigurationInterface LogUtil CommonStrings UserEmailEventsConfigurationInterface LogConfigTypes LogConfigTypeFactory UserEmailEventsConfiguration HashMap

Type UserEmailConfiguration Extends JObject Implements UserEmailConfigurationInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field userEmailEventsConfigurationInterface_UserEmailConfiguration_t:UserEmailEventsConfigurationInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UserEmailConfiguration()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_UserEmailConfiguration:UserEmailConfiguration()
        Self.jfields_UserEmailConfiguration()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
            Self.logUtil_t.putF(Self.commonStrings_t.CONSTRUCTOR, Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Self.setUserEmailEventsConfigurationInterface(New UserEmailEventsConfiguration.jinit_UserEmailEventsConfiguration())
        Return Self
    End Method
    

    Method jinit_UserEmailConfiguration:UserEmailConfiguration(hashMap_l:HashMap)
        Self.jfields_UserEmailConfiguration()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
            Self.logUtil_t.putF(Self.commonStrings_t.CONSTRUCTOR, Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Self.setUserEmailEventsConfigurationInterface(New UserEmailEventsConfiguration.jinit_UserEmailEventsConfiguration(hashMap_l))
        Return Self
    End Method
    

    Method getUserEmailEventsConfigurationInterface:UserEmailEventsConfigurationInterface()
        Return Self.userEmailEventsConfigurationInterface_UserEmailConfiguration_t
    End Method
    

    Method setUserEmailEventsConfigurationInterface(userEmailEventsConfigurationInterface_l:UserEmailEventsConfigurationInterface)
        Self.userEmailEventsConfigurationInterface_UserEmailConfiguration_t = userEmailEventsConfigurationInterface_l
    End Method
End Type

Type UserEmailConfiguration_S
    Global jinst:UserEmailConfiguration_S

    Function jc:UserEmailConfiguration_S()
        If jinst = Null Then
            jinst = New UserEmailConfiguration_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

