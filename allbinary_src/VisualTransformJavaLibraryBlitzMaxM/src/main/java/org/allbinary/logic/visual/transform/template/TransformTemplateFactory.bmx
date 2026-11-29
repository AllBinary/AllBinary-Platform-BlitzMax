' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.template
' juses LogUtil TransformInfoEntityBuilder TransformInfoEntity TransformInfoInterface TransformInfoObjectFactory TransformTemplateInterface LogConfigTypes LogConfigTypeFactory Exception AbeClientInformationInterface HashMap PageContext

Type TransformTemplateFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformTemplateFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TransformTemplateFactory:TransformTemplateFactory()
        Self.jfields_TransformTemplateFactory()
        Return Self
    End Method
    

    Method getInstance:TransformTemplateInterface(abeClientInformation:AbeClientInformationInterface, templateName:String, propertiesHashMap:HashMap, pageContext_l:PageContext)
        Try
            Local transformInfoEntity_l:TransformInfoEntity = TransformInfoEntityBuilder_S.getInstance()
            Local transformInfoInterface_l:TransformInfoInterface = transformInfoEntity_l.get(templateName, propertiesHashMap, pageContext_l)
            Return TransformTemplateInterface(TransformInfoObjectFactory_S.getInstance().getInstance(abeClientInformation, transformInfoInterface_l))
        Catch e:Exception
            Local error:String = "Failed To Get Instance"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Self.logUtil_t.put((error + templateName) + "->TemplateFactory", Self, "getInstance(viewName, HashMap, PageContext)", e)
            End If
            Throw e
        End Try
        Return Null
    End Method
End Type

Type TransformTemplateFactory_S
    Global jinst:TransformTemplateFactory_S
    Field instance:TransformTemplateFactory

    Function jc:TransformTemplateFactory_S()
        If jinst = Null Then
            jinst = New TransformTemplateFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TransformTemplateFactory.jinit_TransformTemplateFactory()
    End Method
    

    Function getInstance:TransformTemplateFactory()
        Return TransformTemplateFactory_S.jc().instance
    End Function
End Type

