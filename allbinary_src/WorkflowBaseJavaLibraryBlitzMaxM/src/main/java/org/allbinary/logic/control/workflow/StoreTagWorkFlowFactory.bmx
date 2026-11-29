' Generated Code Do Not Modify
' package org.allbinary.logic.control.workflow
' juses LogUtil DynamicObjectData LogConfigTypes LogConfigTypeFactory StringMaker CommonStrings AbeFactory StoreWorkFlowInterface LicensingException Exception AbeClientInformationInterface HashMap PageContext

Type StoreTagWorkFlowFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreTagWorkFlowFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_StoreTagWorkFlowFactory:StoreTagWorkFlowFactory()
        Self.jfields_StoreTagWorkFlowFactory()
        Return Self
    End Method
    

    Method getInstance:StoreWorkFlowInterface(abeClientInformation:AbeClientInformationInterface, propertiesHashMap:HashMap, pageContext_l:PageContext)
        Try
            Local workFlowClassName:String = String(propertiesHashMap.get(DynamicObjectData_S.jc().NAME))
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORY) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Creating WorkFlow: ")
                stringBuffer.append(workFlowClassName)
                stringBuffer.append("->")
                stringBuffer.append(JR.className(StoreTagWorkFlowFactory_S.jc().instance))
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.putF(stringBuffer.toString(), Self, commonStrings_l.GET_INSTANCE)
            End If
            Local params:Object[] = New Object[2]
            Local classes:String[] = New String[2]
            classes[0] = JR.className(propertiesHashMap)
            classes[1] = AbeFactory_S.getInstance().getClass(abeClientInformation, "javax.servlet.jsp.PageContext")
            params[0] = propertiesHashMap
            params[1] = pageContext_l
            Return StoreWorkFlowInterface(AbeFactory_S.getInstance().getInstance(abeClientInformation, workFlowClassName, classes, params))
        Catch e:LicensingException
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Local workFlowClassName:String = String(propertiesHashMap.get(DynamicObjectData_S.jc().NAME))
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Error Creating WorkFlow: ")
                stringBuffer.append(workFlowClassName)
                stringBuffer.append("->")
                stringBuffer.append(JR.className(StoreTagWorkFlowFactory_S.jc().instance))
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(stringBuffer.toString(), Self, commonStrings_l.GET_INSTANCE, e)
            End If
            Throw e
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Local workFlowClassName:String = String(propertiesHashMap.get(DynamicObjectData_S.jc().NAME))
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Error Creating WorkFlow: ")
                stringBuffer.append(workFlowClassName)
                stringBuffer.append("->")
                stringBuffer.append(JR.className(StoreTagWorkFlowFactory_S.jc().instance))
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(stringBuffer.toString(), Self, commonStrings_l.GET_INSTANCE, e)
            End If
            Throw e
        End Try
        Return Null
    End Method
End Type

Type StoreTagWorkFlowFactory_S
    Global jinst:StoreTagWorkFlowFactory_S
    Field instance:StoreTagWorkFlowFactory

    Function jc:StoreTagWorkFlowFactory_S()
        If jinst = Null Then
            jinst = New StoreTagWorkFlowFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New StoreTagWorkFlowFactory.jinit_StoreTagWorkFlowFactory()
    End Method
    

    Function getInstance:StoreTagWorkFlowFactory()
        Return StoreTagWorkFlowFactory_S.jc().instance
    End Function
End Type

