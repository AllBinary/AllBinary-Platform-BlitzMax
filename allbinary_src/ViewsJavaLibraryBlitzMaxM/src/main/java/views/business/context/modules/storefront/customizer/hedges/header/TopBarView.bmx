' Generated Code Do Not Modify
' package views.business.context.modules.storefront.customizer.hedges.header
' juses HttpStoreComponentView DomNodeInterface LogUtil HeadingValidation TransformInfoInterface Exception LogConfigTypes LogConfigTypeFactory Node Document

Type TopBarView Extends HttpStoreComponentView Implements DomNodeInterface
    ' logUtil is the field of HttpStoreComponentView
    Field heading:HeadingValidation

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TopBarView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TopBarView:TopBarView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_TopBarView()
        Return Self
    End Method
    

    Method addDomNodeInterfaces()
        Self.addDomNodeInterface(DomNodeInterface(Self))
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Try
            Return Self.heading.toXmlNode(document_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().XSLLOGGINGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "toXmlNode", e)
            End If
            Throw e
        End Try
        Return Null
    End Method
    

    Method view:String()
        Try
            Self.addDomNodeInterfaces()
            Return Super.view()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
End Type

Type TopBarView_S
    Global jinst:TopBarView_S

    Function jc:TopBarView_S()
        If jinst = Null Then
            jinst = New TopBarView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

