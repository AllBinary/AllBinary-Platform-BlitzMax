' Generated Code Do Not Modify
' package org.allbinary.logic.control.workflow
' juses LogUtil DynamicObjectData AbeFactory WorkFlowWrapper WorkFlowInterface LogConfigTypes LogConfigTypeFactory CommonStrings LicensingException Exception AbeClientInformationInterface HashMap

Type DbWorkFlowFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DbWorkFlowFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_DbWorkFlowFactory:DbWorkFlowFactory()
        Self.jfields_DbWorkFlowFactory()
        Return Self
    End Method
    

    Method getInstance:WorkFlowInterface(abeClientInformation:AbeClientInformationInterface, hashMap_l:HashMap)
        Try
            Local className:String = String(hashMap_l.get(DynamicObjectData_S.jc().NAME))
            Local params:Object[] = New Object[1]
            Local classes:String[] = New String[1]
            classes[0] = JR.className(hashMap_l)
            params[0] = hashMap_l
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
End Type

Type DbWorkFlowFactory_S
    Global jinst:DbWorkFlowFactory_S
    Field instance:DbWorkFlowFactory

    Function jc:DbWorkFlowFactory_S()
        If jinst = Null Then
            jinst = New DbWorkFlowFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New DbWorkFlowFactory.jinit_DbWorkFlowFactory()
    End Method
    

    Function getInstance:DbWorkFlowFactory()
        Return DbWorkFlowFactory_S.jc().instance
    End Function
End Type

