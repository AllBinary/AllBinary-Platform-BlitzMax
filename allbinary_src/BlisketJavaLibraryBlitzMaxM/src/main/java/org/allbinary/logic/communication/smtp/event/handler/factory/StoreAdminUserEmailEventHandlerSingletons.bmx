' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.event.handler.factory
' juses LogUtil CommonStrings StdUtil HashMap LogConfigTypes LogConfigTypeFactory UserEmailEventHandler UserEntityFactory BasicArrayList EmailEventHandlerUtil UserEmailEventNameData AbeClientInformationInterface StoreFrontInterface Exception

Type StoreAdminUserEmailEventHandlerSingletons Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field userEmailEventHandlerHashMap_StoreAdminUserEmailEventHandlerSingletons:HashMap

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreAdminUserEmailEventHandlerSingletons()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.userEmailEventHandlerHashMap_StoreAdminUserEmailEventHandlerSingletons = StdUtil_S.getInstance().createHashMap()
    End Method
    

    Method jinit_StoreAdminUserEmailEventHandlerSingletons:StoreAdminUserEmailEventHandlerSingletons()
        Self.jfields_StoreAdminUserEmailEventHandlerSingletons()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method getInstance:UserEmailEventHandler(userEmailEventNameData_l:UserEmailEventNameData, abeClientInformation:AbeClientInformationInterface, storeFrontInterface_l:StoreFrontInterface)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.GET_INSTANCE)
        End If
        Local userEmailEventHandler_l:UserEmailEventHandler = UserEmailEventHandler(Self.userEmailEventHandlerHashMap_StoreAdminUserEmailEventHandlerSingletons.get(userEmailEventNameData_l))
        If userEmailEventHandler_l = Null Then
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
                Self.logUtil_t.putF("Creating New Named UserEmailEventHandler", Self, Self.commonStrings_t.GET_INSTANCE)
            End If
            Local userVector:BasicArrayList = UserEntityFactory_S.getInstance().getStoreManagers(storeFrontInterface_l)
            Local newUserEmailEventHandler:UserEmailEventHandler = EmailEventHandlerUtil_S.getInstance().getEventHandler(abeClientInformation, userEmailEventNameData_l, userVector)
            Self.userEmailEventHandlerHashMap_StoreAdminUserEmailEventHandlerSingletons.put(userEmailEventNameData_l, newUserEmailEventHandler)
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

Type StoreAdminUserEmailEventHandlerSingletons_S
    Global jinst:StoreAdminUserEmailEventHandlerSingletons_S
    Field instance:StoreAdminUserEmailEventHandlerSingletons

    Function jc:StoreAdminUserEmailEventHandlerSingletons_S()
        If jinst = Null Then
            jinst = New StoreAdminUserEmailEventHandlerSingletons_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New StoreAdminUserEmailEventHandlerSingletons.jinit_StoreAdminUserEmailEventHandlerSingletons()
    End Method
    

    Function getInstance:StoreAdminUserEmailEventHandlerSingletons()
        Return StoreAdminUserEmailEventHandlerSingletons_S.jc().instance
    End Function
End Type

