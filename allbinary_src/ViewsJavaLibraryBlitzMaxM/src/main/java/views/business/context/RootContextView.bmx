' Generated Code Do Not Modify
' package views.business.context
' juses HttpStoreComponentView TransformTemplateInterface LogUtil LogConfigTypes LogConfigTypeFactory TransformInfoInterface Exception TransformFactory TransformInterface NoTemplateTransformInfoObjectConfig BasicArrayList TransformInfo StringValidationUtil

Type RootContextView Extends HttpStoreComponentView Implements TransformTemplateInterface
    ' logUtil is the field of HttpStoreComponentView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RootContextView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_RootContextView:RootContextView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_RootContextView()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("View Name: " + transformInfoInterface_l.getName(), Self, "RootContextView()")
        End If
        Return Self
    End Method
    

    Method view:String()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("View Name: " + Self.getTransformInfoInterface().getName(), Self, "view()")
            End If
            Local viewName:String = Self.getName()
            Local componentInterface:TransformInterface = TransformFactory_S.getInstance().getInstance(Self.abeClientInformation, viewName, Self.getTransformInfoInterface())
            Return componentInterface.view()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
    

    Method getName:String()
        Try
            Local objectConfig:NoTemplateTransformInfoObjectConfig = New NoTemplateTransformInfoObjectConfig.jinit_NoTemplateTransformInfoObjectConfig(Self.getTransformInfoInterface(), Self.getTransformInfoInterface().getObjectConfigInterface().toXmlDoc())
            Local componentsVector:BasicArrayList = objectConfig.getTransforms()
            If componentsVector.size() = 0 Then
                Throw New Exception.jinit_Exception("Template View Not Set - No Components")
            End If
            If componentsVector.size() > 1 Then
                Throw New Exception.jinit_Exception("To Many Root Template Views: " + String(componentsVector.size()))
            End If
            Local transformInfoInterface_l:TransformInfo = TransformInfo(componentsVector.get(0))
            Local viewName:String = transformInfoInterface_l.getName()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("Root Template With View Name: " + viewName, Self, "getName()")
            End If
            If StringValidationUtil_S.getInstance().isEmpty(viewName) Then
                Throw New Exception.jinit_Exception("Template View Not Set - No View Name")
            End If
            Return viewName
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "getName()", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
End Type

Type RootContextView_S
    Global jinst:RootContextView_S

    Function jc:RootContextView_S()
        If jinst = Null Then
            jinst = New RootContextView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

