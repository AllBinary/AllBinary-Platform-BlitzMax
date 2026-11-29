' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform
' juses LogUtil CommonStrings LogConfigTypes LogConfigTypeFactory TransformInfoHttpInterface TransformInfoEntityBuilder TransformInfoEntity TransformInfoInterface Exception TransformInfoObjectFactory TransformInterface AbeClientInformationInterface TransformInfoData TransformInfoHttpFactory StringMaker HashMap PageContext

Type TransformFactory Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_TransformFactory:TransformFactory()
        Self.jfields_TransformFactory()
        Return Self
    End Method
    

    Method getInstance:TransformInterface(abeClientInformation:AbeClientInformationInterface, viewName:String, ownerTransformInfoInterface:TransformInfoInterface)
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORY) Then
                Self.logUtil_t.putF("Creating Transform: " + viewName, Self, Self.commonStrings_t.GET_INSTANCE)
            End If
            Local ownerTransformInfoHttpInterface:TransformInfoHttpInterface = TransformInfoHttpInterface(ownerTransformInfoInterface)
            Local transformInfoEntity_l:TransformInfoEntity = TransformInfoEntityBuilder_S.getInstance()
            Local transformInfoInterface_l:TransformInfoInterface = transformInfoEntity_l.get(viewName, ownerTransformInfoHttpInterface.getPropertiesHashMap(), ownerTransformInfoHttpInterface.getPageContext())
            If transformInfoInterface_l = Null Then
                Throw New Exception.jinit_Exception("No Such View In DB: " + viewName)
            End If
            transformInfoInterface_l.setChild()
            Local anyType:Object = TransformInfoObjectFactory_S.getInstance().getInstance(abeClientInformation, transformInfoInterface_l)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORY) Then
                Self.logUtil_t.putF("Created Transform: " + viewName, Self, Self.commonStrings_t.GET_INSTANCE)
            End If
            Return TransformInterface(anyType)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.GET_INSTANCE, e)
            End If
            Throw e
        End Try
        Return Null
    End Method
    

    Method getInstance:TransformInterface(abeClientInformation:AbeClientInformationInterface, propertiesHashMap:HashMap, pageContext_l:PageContext)
        Try
            Local transformInfoData_l:TransformInfoData = TransformInfoData_S.getInstance()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORY) Then
                Self.logUtil_t.putF("Creating Transform: " + JR.str(propertiesHashMap.get(transformInfoData_l.NAME)), Self, Self.commonStrings_t.GET_INSTANCE)
            End If
            Local transformInfoEntity_l:TransformInfoEntity = TransformInfoEntityBuilder_S.getInstance()
            Local transformInfoInterface_l:TransformInfoInterface = transformInfoEntity_l.get(String(propertiesHashMap.get(transformInfoData_l.NAME)), propertiesHashMap, pageContext_l)
            If transformInfoInterface_l <> Null Then
                transformInfoInterface_l.override_(propertiesHashMap)
            Else
                transformInfoInterface_l = TransformInfoInterface(TransformInfoHttpFactory_S.getInstance(propertiesHashMap, pageContext_l))
            End If
            Local anyType:Object = TransformInfoObjectFactory_S.getInstance().getInstance(abeClientInformation, transformInfoInterface_l)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORY) Then
                Self.logUtil_t.putF("Created Transform: " + JR.str(propertiesHashMap.get(transformInfoData_l.NAME)), Self, Self.commonStrings_t.GET_INSTANCE)
            End If
            Return TransformInterface(anyType)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Failed To Get Instance: ")
                stringBuffer.append(String(propertiesHashMap.get(TransformInfoData_S.getInstance().NAME)))
                stringBuffer.append("->TransformFactory")
                Self.logUtil_t.put(stringBuffer.toString(), Self, Self.commonStrings_t.GET_INSTANCE, e)
            End If
            Throw e
        End Try
        Return Null
    End Method
    

    Method getInstance:TransformInterface(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface)
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORY) Then
                Self.logUtil_t.putF("Creating Transform: " + transformInfoInterface_l.getName(), Self, "getInstance(TransformInfoInterface)")
            End If
            Local anyType:Object = TransformInfoObjectFactory_S.getInstance().getInstance(abeClientInformation, transformInfoInterface_l)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORY) Then
                Self.logUtil_t.putF("Created Transform: " + transformInfoInterface_l.getName(), Self, "getInstance(TransformInfoInterface)")
            End If
            Return TransformInterface(anyType)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "getInstance(TransformInfoInterface)", e)
            End If
            Throw e
        End Try
        Return Null
    End Method
End Type

Type TransformFactory_S
    Global jinst:TransformFactory_S
    Field instance:TransformFactory

    Function jc:TransformFactory_S()
        If jinst = Null Then
            jinst = New TransformFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TransformFactory.jinit_TransformFactory()
    End Method
    

    Function getInstance:TransformFactory()
        Return TransformFactory_S.jc().instance
    End Function
End Type

