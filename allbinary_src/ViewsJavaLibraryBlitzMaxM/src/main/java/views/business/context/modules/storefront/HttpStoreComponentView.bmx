' Generated Code Do Not Modify
' package views.business.context.modules.storefront
' juses HttpComponentView LogUtil CommonStrings LogConfigTypes LogConfigTypeFactory TransformStoreDocumentFactory TransformInfoInterface Exception XmlDocumentHelper StoreTransformer

Type HttpStoreComponentView Extends HttpComponentView
    ' logUtil is the field of HttpComponentView
    ' commonStrings is the field of TransformInfoHttpComposite

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HttpStoreComponentView()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_HttpStoreComponentView:HttpStoreComponentView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpComponentView(transformInfoInterface_l)
        Self.jfields_HttpStoreComponentView()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("View Name: " + transformInfoInterface_l.getName(), Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Self.setTransformDocumentInterface(TransformStoreDocumentFactory_S.getInstance(Self.getPageContext(), Self.getWeblisketSession()))
        Return Self
    End Method
    

    Method view:String()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "view")
            End If
            Self.toXmlDoc()
            Local success:String = XmlDocumentHelper_S.toString(Self.getDoc())
            Local result:String = New StoreTransformer.jinit_StoreTransformer(Self.abeClientInformation, Self.getTransformInfoInterface()).translate(success)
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

Type HttpStoreComponentView_S
    Global jinst:HttpStoreComponentView_S

    Function jc:HttpStoreComponentView_S()
        If jinst = Null Then
            jinst = New HttpStoreComponentView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

