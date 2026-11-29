' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.configuration.user.event
' juses UserEmailEventConfigurationInterface LogUtil StringUtil LogConfigTypes LogConfigTypeFactory UserEmailEventConfigurationData HashMap

Type UserEmailEventConfiguration Extends JObject Implements UserEmailEventConfigurationInterface
    Field logUtil_t:LogUtil
    Field name_UserEmailEventConfiguration:String
    Field eventListenerClassPath_UserEmailEventConfiguration:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UserEmailEventConfiguration()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_UserEmailEventConfiguration:UserEmailEventConfiguration()
        Self.jfields_UserEmailEventConfiguration()
        Self.setName(StringUtil_S.getInstance().EMPTY_STRING)
        Self.setEventListenerClassPath(StringUtil_S.getInstance().EMPTY_STRING)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
            Self.logUtil_t.putF("New", Self, " Constructor")
        End If
        Return Self
    End Method
    

    Method jinit_UserEmailEventConfiguration:UserEmailEventConfiguration(hashMap_l:HashMap)
        Self.jfields_UserEmailEventConfiguration()
        Self.setName(String(hashMap_l.get(UserEmailEventConfigurationData_S.jc().NAME)))
        Self.setEventListenerClassPath(String(hashMap_l.get(UserEmailEventConfigurationData_S.jc().LISTENER_CLASSPATH)))
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
            Self.logUtil_t.putF("Log: " + Self.log(), Self, " Constructor")
        End If
        Return Self
    End Method
    

    Method getName:String()
        Return Self.name_UserEmailEventConfiguration
    End Method
    

    Method setName(name:String)
        Self.name_UserEmailEventConfiguration = name
    End Method
    

    Method getEventListenerClassPath:String()
        Return Self.eventListenerClassPath_UserEmailEventConfiguration
    End Method
    

    Method setEventListenerClassPath(eventListenerClassPath:String)
        Self.eventListenerClassPath_UserEmailEventConfiguration = eventListenerClassPath
    End Method
    

    Method log:String()
        Return (((("~nUser Email Event Log Info:" + "~nName: ") + Self.getName()) + "~nEventListenerClassPath: ") + Self.getEventListenerClassPath())
    End Method
End Type

Type UserEmailEventConfiguration_S
    Global jinst:UserEmailEventConfiguration_S

    Function jc:UserEmailEventConfiguration_S()
        If jinst = Null Then
            jinst = New UserEmailEventConfiguration_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

