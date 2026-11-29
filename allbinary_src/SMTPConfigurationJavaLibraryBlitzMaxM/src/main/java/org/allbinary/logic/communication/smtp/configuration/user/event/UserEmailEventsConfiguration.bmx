' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.configuration.user.event
' juses UserEmailEventsConfigurationInterface LogUtil CommonStrings HashMap StdUtil LogConfigTypes LogConfigTypeFactory UserEmailEventConfigurationInterface UserEmailEventListenerFactory UserEmailEventListenerInterface AbeClientInformationInterface UserEmailEventNameData UserInterface Exception

Type UserEmailEventsConfiguration Extends JObject Implements UserEmailEventsConfigurationInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field emailEventHashMap_UserEmailEventsConfiguration:HashMap

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UserEmailEventsConfiguration()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_UserEmailEventsConfiguration:UserEmailEventsConfiguration()
        Self.jfields_UserEmailEventsConfiguration()
        Self.init()
        Return Self
    End Method
    

    Method jinit_UserEmailEventsConfiguration:UserEmailEventsConfiguration(hashMap_l:HashMap)
        Self.jfields_UserEmailEventsConfiguration()
        Self.init()
        Return Self
    End Method
    

    Method init()
        Self.emailEventHashMap_UserEmailEventsConfiguration = StdUtil_S.getInstance().createHashMap()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
            Self.logUtil_t.putF(Self.commonStrings_t.CONSTRUCTOR, Self, " Constructor")
        End If
    End Method
    

    Method getEventConfigurationHashMap:HashMap()
        Return Self.emailEventHashMap_UserEmailEventsConfiguration
    End Method
    

    Method addUserEmailEventConfiguration(userEmailEventConfigurationInterface_l:UserEmailEventConfigurationInterface)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
            Self.logUtil_t.putF("Adding: " + userEmailEventConfigurationInterface_l.log(), Self, "addUserEmailEventConfiguration")
        End If
        Self.emailEventHashMap_UserEmailEventsConfiguration.put(userEmailEventConfigurationInterface_l.getName(), userEmailEventConfigurationInterface_l)
    End Method
    

    Method getEventListener:UserEmailEventListenerInterface(abeClientInformation:AbeClientInformationInterface, userEmailEventNameData_l:UserEmailEventNameData, userInterface_l:UserInterface)
        Local userEmailEventConfigurationInterface_l:UserEmailEventConfigurationInterface = UserEmailEventConfigurationInterface(Self.emailEventHashMap_UserEmailEventsConfiguration.get(userEmailEventNameData_l.toString()))
        Return UserEmailEventListenerFactory_S.getInstance(abeClientInformation, userEmailEventConfigurationInterface_l, userInterface_l)
    End Method
End Type

Type UserEmailEventsConfiguration_S
    Global jinst:UserEmailEventsConfiguration_S

    Function jc:UserEmailEventsConfiguration_S()
        If jinst = Null Then
            jinst = New UserEmailEventsConfiguration_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

