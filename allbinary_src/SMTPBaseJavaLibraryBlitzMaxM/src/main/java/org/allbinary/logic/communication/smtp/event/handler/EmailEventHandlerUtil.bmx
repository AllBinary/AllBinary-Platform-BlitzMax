' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.event.handler
' juses LogUtil LogConfigTypes LogConfigTypeFactory StringMaker UserEmailEventHandler LogUserEmailEventListenerModule UserInterface BasicArrayList AbeClientInformationInterface UserEmailEventNameData Exception UserConfigurationInterface UserEmailConfigurationInterface UserEmailEventsConfigurationInterface UserEmailEventListenerInterface BasicArrayListD

Type EmailEventHandlerUtil Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_EmailEventHandlerUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_EmailEventHandlerUtil:EmailEventHandlerUtil()
        Self.jfields_EmailEventHandlerUtil()
        Return Self
    End Method
    

    Method getEventHandler:UserEmailEventHandler(abeClientInformation:AbeClientInformationInterface, userEmailEventNameData_l:UserEmailEventNameData, userVector:BasicArrayList)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Returning UserEmailEventHandler for ")
            stringBuffer.appendint(userVector.size())
            stringBuffer.append(" users.")
            Self.logUtil_t.putF(stringBuffer.toString(), Self, "getEventHandler")
        End If
        Local userEmailEventHandler_l:UserEmailEventHandler = New UserEmailEventHandler.jinit_UserEmailEventHandler()
        userEmailEventHandler_l.addListener(New LogUserEmailEventListenerModule.jinit_LogUserEmailEventListenerModule())
        Local size:Int = userVector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local userInterface_l:UserInterface = UserInterface(userVector.get(index))
            Local vector:BasicArrayList = EmailEventHandlerUtil_S.getUserEmailEventListenerVector(abeClientInformation, userEmailEventNameData_l, userInterface_l)
            userEmailEventHandler_l.addListener(vector)
                index :+ 1
            Wend
        End If
        Return userEmailEventHandler_l
    End Method
End Type

Type EmailEventHandlerUtil_S
    Global jinst:EmailEventHandlerUtil_S
    Field instance:EmailEventHandlerUtil

    Function jc:EmailEventHandlerUtil_S()
        If jinst = Null Then
            jinst = New EmailEventHandlerUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New EmailEventHandlerUtil.jinit_EmailEventHandlerUtil()
    End Method
    

    Function getInstance:EmailEventHandlerUtil()
        Return EmailEventHandlerUtil_S.jc().instance
    End Function
    

    Function getUserEmailEventListenerVector:BasicArrayList(abeClientInformation:AbeClientInformationInterface, userEmailEventNameData_l:UserEmailEventNameData, userInterface_l:UserInterface)
        Local userConfigurationInterface_l:UserConfigurationInterface = userInterface_l.getUserConfigurationInterface()
        Local userEmailConfigurationInterface_l:UserEmailConfigurationInterface = userConfigurationInterface_l.getUserEmailConfigurationInterface()
        Local userEmailEventsConfigurationInterface_l:UserEmailEventsConfigurationInterface = userEmailConfigurationInterface_l.getUserEmailEventsConfigurationInterface()
        Local userEmailEventListenerInterface_l:UserEmailEventListenerInterface = userEmailEventsConfigurationInterface_l.getEventListener(abeClientInformation, userEmailEventNameData_l, userInterface_l)
        Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        vector.add(userEmailEventListenerInterface_l)
        Return vector
    End Function
End Type

