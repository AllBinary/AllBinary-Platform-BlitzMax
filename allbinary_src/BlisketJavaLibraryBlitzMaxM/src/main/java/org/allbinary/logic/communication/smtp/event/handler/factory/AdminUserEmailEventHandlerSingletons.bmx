' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.event.handler.factory
' juses LogUtil CommonStrings StdUtil HashMap LogConfigTypes LogConfigTypeFactory UserEmailEventHandler UserEntityFactory BasicArrayList EmailEventHandlerUtil AbeClientInformationInterface UserEmailEventNameData Exception

Type AdminUserEmailEventHandlerSingletons Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field userEmailEventHandlerHashMap_AdminUserEmailEventHandlerSingletons:HashMap

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AdminUserEmailEventHandlerSingletons()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.userEmailEventHandlerHashMap_AdminUserEmailEventHandlerSingletons = StdUtil_S.getInstance().createHashMap()
    End Method
    

    Method jinit_AdminUserEmailEventHandlerSingletons:AdminUserEmailEventHandlerSingletons()
        Self.jfields_AdminUserEmailEventHandlerSingletons()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method getInstance:UserEmailEventHandler(abeClientInformation:AbeClientInformationInterface, userEmailEventNameData_l:UserEmailEventNameData)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.GET_INSTANCE)
        End If
        Local userEmailEventHandler_l:UserEmailEventHandler = UserEmailEventHandler(Self.userEmailEventHandlerHashMap_AdminUserEmailEventHandlerSingletons.get(userEmailEventNameData_l))
        If userEmailEventHandler_l = Null Then
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
                Self.logUtil_t.putF("Creating New Named UserEmailEventHandler", Self, Self.commonStrings_t.GET_INSTANCE)
            End If
            Local userVector:BasicArrayList = UserEntityFactory_S.getInstance().getAdministrators()
            Local newUserEmailEventHandler:UserEmailEventHandler = EmailEventHandlerUtil_S.getInstance().getEventHandler(abeClientInformation, userEmailEventNameData_l, userVector)
            Self.userEmailEventHandlerHashMap_AdminUserEmailEventHandlerSingletons.put(userEmailEventNameData_l, newUserEmailEventHandler)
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

Type AdminUserEmailEventHandlerSingletons_S
    Global jinst:AdminUserEmailEventHandlerSingletons_S
    Field instance:AdminUserEmailEventHandlerSingletons

    Function jc:AdminUserEmailEventHandlerSingletons_S()
        If jinst = Null Then
            jinst = New AdminUserEmailEventHandlerSingletons_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AdminUserEmailEventHandlerSingletons.jinit_AdminUserEmailEventHandlerSingletons()
    End Method
    

    Function getInstance:AdminUserEmailEventHandlerSingletons()
        Return AdminUserEmailEventHandlerSingletons_S.jc().instance
    End Function
End Type

