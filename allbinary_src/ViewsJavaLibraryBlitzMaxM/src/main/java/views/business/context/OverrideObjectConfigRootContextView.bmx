' Generated Code Do Not Modify
' package views.business.context
' juses HttpStoreComponentView LogUtil LogConfigTypes LogConfigTypeFactory TransformInfoInterface Exception TransformInfoHttp StringMaker CommonSeps GeneratorTransformInfoData RootTransformInfoData Document XmlDocumentHelper TransformFactory TransformInterface TransformTemplateInterface TransformInfoObjectConfigAndManipulatorFactory TransformInfoObjectConfigInterface

Type OverrideObjectConfigRootContextView Extends HttpStoreComponentView
    ' logUtil is the field of HttpStoreComponentView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OverrideObjectConfigRootContextView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_OverrideObjectConfigRootContextView:OverrideObjectConfigRootContextView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_OverrideObjectConfigRootContextView()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("View Name: " + transformInfoInterface_l.getName(), Self, "OverrideObjectRootContextView()")
        End If
        Return Self
    End Method
    

    Method view:String()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("View Name: " + Self.getTransformInfoInterface().getName(), Self, "view()")
            End If
            Local rootTransformInfoInterface:TransformInfoInterface = TransformInfoInterface(New TransformInfoHttp.jinit_TransformInfoHttp(TransformInfoHttp(Self.getTransformInfoInterface())))
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(Self.getTransformInfoInterface().getStoreName())
            stringBuffer.append(CommonSeps_S.getInstance().SPACE)
            Local nameStart:String = stringBuffer.toString()
            If JR.indexOf(Self.getTransformInfoInterface().getName(), GeneratorTransformInfoData_S.jc().NAME) > 0 Then
                rootTransformInfoInterface.setName(nameStart + GeneratorTransformInfoData_S.jc().NAME)
            ElseIf JR.indexOf(Self.getTransformInfoInterface().getName(), RootTransformInfoData_S.jc().NAME) > 0 Then
                rootTransformInfoInterface.setName(nameStart + RootTransformInfoData_S.jc().NAME)
            Else
                Throw New Exception.jinit_Exception("Override Currently Not Supported")
            End If
            Local overrideObjectConfigDocument:Document = Self.getTransformInfoInterface().getObjectConfigInterface().toXmlDoc()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("Retrieved OverrideObjectConfig: " + XmlDocumentHelper_S.toString(overrideObjectConfigDocument), Self, "view()")
            End If
            Local transformFactory_l:TransformFactory = TransformFactory_S.getInstance()
            Local rootComponentInterface:TransformInterface = transformFactory_l.getInstance(Self.abeClientInformation, rootTransformInfoInterface.getName(), rootTransformInfoInterface)
            Local transformTemplateInterface_l:TransformTemplateInterface = TransformTemplateInterface(rootComponentInterface)
            Local componentInterface:TransformInterface = transformFactory_l.getInstance(Self.abeClientInformation, transformTemplateInterface_l.getName(), rootComponentInterface.getTransformInfoInterface())
            Local transformInfoObjectConfigInterface_l:TransformInfoObjectConfigInterface = TransformInfoObjectConfigAndManipulatorFactory_S.getInstance().getInstance(Self.abeClientInformation, componentInterface.getTransformInfoInterface(), overrideObjectConfigDocument)
            componentInterface.getTransformInfoInterface().setObjectConfigInterface(transformInfoObjectConfigInterface_l)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("Set OverrideObjectConfig: " + componentInterface.getTransformInfoInterface().getObjectConfigInterface().toString(), Self, "view()")
            End If
            Return componentInterface.view()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
End Type

Type OverrideObjectConfigRootContextView_S
    Global jinst:OverrideObjectConfigRootContextView_S

    Function jc:OverrideObjectConfigRootContextView_S()
        If jinst = Null Then
            jinst = New OverrideObjectConfigRootContextView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

