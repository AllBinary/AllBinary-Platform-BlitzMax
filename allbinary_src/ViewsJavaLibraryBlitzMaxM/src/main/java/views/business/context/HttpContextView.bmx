' Generated Code Do Not Modify
' package views.business.context
' juses HttpComponentView LogUtil CommonStrings LogConfigTypes LogConfigTypeFactory TransformHttpRequestDocumentFactory TransformInfoInterface Exception XmlDocumentHelper ContextTransformer

Type HttpContextView Extends HttpComponentView
    ' logUtil is the field of HttpComponentView
    ' commonStrings is the field of TransformInfoHttpComposite

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HttpContextView()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_HttpContextView:HttpContextView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpComponentView(transformInfoInterface_l)
        Self.jfields_HttpContextView()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("View Name: " + transformInfoInterface_l.getName(), Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Self.setTransformDocumentInterface(TransformHttpRequestDocumentFactory_S.getInstance(Self.getPageContext(), Self.getWeblisketSession()))
        Return Self
    End Method
    

    Method view:String()
        Try
            Self.toXmlDoc()
            Local success:String = XmlDocumentHelper_S.toString(Self.getDoc())
            Local result:String = New ContextTransformer.jinit_ContextTransformer(Self.abeClientInformation, Self.getTransformInfoInterface()).translate(success)
            Return result
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
End Type

Type HttpContextView_S
    Global jinst:HttpContextView_S

    Function jc:HttpContextView_S()
        If jinst = Null Then
            jinst = New HttpContextView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

