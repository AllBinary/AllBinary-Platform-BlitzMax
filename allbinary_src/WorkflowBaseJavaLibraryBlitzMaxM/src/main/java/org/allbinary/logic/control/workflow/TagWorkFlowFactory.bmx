' Generated Code Do Not Modify
' package org.allbinary.logic.control.workflow
' juses LogUtil DynamicObjectData AbeFactory WorkFlowInterface LogConfigTypes LogConfigTypeFactory StringMaker CommonStrings LicensingException Exception AbeClientInformationInterface HashMap PageContext

Type TagWorkFlowFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TagWorkFlowFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TagWorkFlowFactory:TagWorkFlowFactory()
        Self.jfields_TagWorkFlowFactory()
        Return Self
    End Method
    

    Method getInstance:WorkFlowInterface(abeClientInformation:AbeClientInformationInterface, propertiesHashMap:HashMap, pageContext_l:PageContext)
        Try
            Local workFlowClassName:String = String(propertiesHashMap.get(DynamicObjectData_S.jc().NAME))
            Local params:Object[] = New Object[2]
            Local classes:String[] = New String[2]
            classes[0] = JR.className(propertiesHashMap)
            classes[1] = AbeFactory_S.getInstance().getClass(abeClientInformation, "javax.servlet.jsp.PageContext")
            params[0] = propertiesHashMap
            params[1] = pageContext_l
            Return WorkFlowInterface(AbeFactory_S.getInstance().getInstance(abeClientInformation, workFlowClassName, classes, params))
        Catch e:LicensingException
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Local workFlowClassName:String = String(propertiesHashMap.get(DynamicObjectData_S.jc().NAME))
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Failed To Get Instance: ")
                stringBuffer.append(workFlowClassName)
                stringBuffer.append("->")
                stringBuffer.append(JR.className(TagWorkFlowFactory_S.jc().instance))
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(stringBuffer.toString(), Self, commonStrings_l.GET_INSTANCE, e)
            End If
            Throw e
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Local workFlowClassName:String = String(propertiesHashMap.get(DynamicObjectData_S.jc().NAME))
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Failed To Get Instance: ")
                stringBuffer.append(workFlowClassName)
                stringBuffer.append("->")
                stringBuffer.append(JR.className(TagWorkFlowFactory_S.jc().instance))
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(stringBuffer.toString(), Self, commonStrings_l.GET_INSTANCE, e)
            End If
            Throw e
        End Try
        Return Null
    End Method
End Type

Type TagWorkFlowFactory_S
    Global jinst:TagWorkFlowFactory_S
    Field instance:TagWorkFlowFactory

    Function jc:TagWorkFlowFactory_S()
        If jinst = Null Then
            jinst = New TagWorkFlowFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TagWorkFlowFactory.jinit_TagWorkFlowFactory()
    End Method
    

    Function getInstance:TagWorkFlowFactory()
        Return TagWorkFlowFactory_S.jc().instance
    End Function
End Type

