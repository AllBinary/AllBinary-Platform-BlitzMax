' Generated Code Do Not Modify
' package org.allbinary.logic.control.workflow
' juses LogUtil DynamicObjectData AbeFactory WorkFlowWrapper WorkFlowInterface LogConfigTypes LogConfigTypeFactory CommonStrings LicensingException Exception AbeClientInformationInterface HashMap PageContext StringUtil

Type NewWorkFlowFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NewWorkFlowFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_NewWorkFlowFactory:NewWorkFlowFactory()
        Self.jfields_NewWorkFlowFactory()
        Return Self
    End Method
    

    Method getInstance:WorkFlowInterface(abeClientInformation:AbeClientInformationInterface, hashMap_l:HashMap, pageContext_l:PageContext)
        Try
            Local className:String = String(hashMap_l.get(DynamicObjectData_S.jc().NAME))
            Local params:Object[] = New Object[2]
            Local classes:String[] = New String[2]
            classes[0] = JR.className(hashMap_l)
            classes[1] = AbeFactory_S.getInstance().getClass(abeClientInformation, "javax.servlet.jsp.PageContext")
            params[0] = hashMap_l
            params[1] = pageContext_l
            Local anyType:Object = AbeFactory_S.getInstance().getInstance(abeClientInformation, className, classes, params)
            Return WorkFlowInterface(New WorkFlowWrapper.jinit_WorkFlowWrapper(anyType))
        Catch e:LicensingException
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, "getInstance(HashMap)", e)
            End If
            Throw e
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, "getInstance(HashMap)", e)
            End If
            Throw e
        End Try
        Return Null
    End Method
    

    Method getInstance:WorkFlowInterface(abeClientInformation:AbeClientInformationInterface, className:String)
        Try
            Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
            If (className <> Null) And ((className).Compare(stringUtil_l.EMPTY_STRING) <> 0) Then
                Local anyType:Object = AbeFactory_S.getInstance().getInstance(abeClientInformation, className, Null, Null)
                Return WorkFlowInterface(New WorkFlowWrapper.jinit_WorkFlowWrapper(anyType))
            Else
                Throw New Exception.jinit_Exception("No WorkFlow ClassName")
            End If
        Catch e:LicensingException
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.GET_INSTANCE, e)
            End If
            Throw e
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.GET_INSTANCE, e)
            End If
            Throw e
        End Try
        Return Null
    End Method
End Type

Type NewWorkFlowFactory_S
    Global jinst:NewWorkFlowFactory_S
    Field instance:NewWorkFlowFactory

    Function jc:NewWorkFlowFactory_S()
        If jinst = Null Then
            jinst = New NewWorkFlowFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New NewWorkFlowFactory.jinit_NewWorkFlowFactory()
    End Method
    

    Function getInstance:NewWorkFlowFactory()
        Return NewWorkFlowFactory_S.jc().instance
    End Function
End Type

