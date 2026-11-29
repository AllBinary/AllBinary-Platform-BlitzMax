' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.event.handler.factory
' juses LogUtil CommonStrings StdUtil HashMap LogConfigTypes LogConfigTypeFactory UserEmailEventHandler EmailEventHandlerUtil BasicArrayList LogUserEmailEventListenerModule AbeClientInformationInterface UserEmailEventNameData UserInterface Exception

Type UserEmailEventHandlerSingletons Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field userEmailEventHandlerHashMap_UserEmailEventHandlerSingletons:HashMap

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UserEmailEventHandlerSingletons()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.userEmailEventHandlerHashMap_UserEmailEventHandlerSingletons = StdUtil_S.getInstance().createHashMap()
    End Method
    

    Method jinit_UserEmailEventHandlerSingletons:UserEmailEventHandlerSingletons()
        Self.jfields_UserEmailEventHandlerSingletons()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method getInstance:UserEmailEventHandler(abeClientInformation:AbeClientInformationInterface, userEmailEventNameData_l:UserEmailEventNameData, userInterface_l:UserInterface)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.GET_INSTANCE)
        End If
        Local userEmailEventHandler_l:UserEmailEventHandler = UserEmailEventHandler(Self.userEmailEventHandlerHashMap_UserEmailEventHandlerSingletons.get(userEmailEventNameData_l))
        If userEmailEventHandler_l = Null Then
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
                Self.logUtil_t.putF("Creating New Named UserEmailEventHandler", Self, Self.commonStrings_t.GET_INSTANCE)
            End If
            Local newUserEmailEventHandler:UserEmailEventHandler = New UserEmailEventHandler.jinit_UserEmailEventHandler()
            Local vector:BasicArrayList = EmailEventHandlerUtil_S.getUserEmailEventListenerVector(abeClientInformation, userEmailEventNameData_l, userInterface_l)
            newUserEmailEventHandler.addListener(vector)
            newUserEmailEventHandler.addListener(New LogUserEmailEventListenerModule.jinit_LogUserEmailEventListenerModule())
            Self.userEmailEventHandlerHashMap_UserEmailEventHandlerSingletons.put(userEmailEventNameData_l, newUserEmailEventHandler)
            Return newUserEmailEventHandler
        Else
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
                Self.logUtil_t.putF("Returning existing UserEmailEventHandler", Self, Self.commonStrings_t.GET_INSTANCE)
            End If
            Return userEmailEventHandler_l
        End If
        Return Null
    End Method
End Type

Type UserEmailEventHandlerSingletons_S
    Global jinst:UserEmailEventHandlerSingletons_S
    Field instance:UserEmailEventHandlerSingletons

    Function jc:UserEmailEventHandlerSingletons_S()
        If jinst = Null Then
            jinst = New UserEmailEventHandlerSingletons_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New UserEmailEventHandlerSingletons.jinit_UserEmailEventHandlerSingletons()
    End Method
    

    Function getInstance:UserEmailEventHandlerSingletons()
        Return UserEmailEventHandlerSingletons_S.jc().instance
    End Function
End Type

