' Generated Code Do Not Modify
' package views.business.context.modules.storefront.customizer.includes.meta
' juses HttpStoreComponentView DomNodeInterface LogUtil MetasValidation TransformInfoInterface Exception LogConfigTypes LogConfigTypeFactory Node Document

Type MetaView Extends HttpStoreComponentView Implements DomNodeInterface
    ' logUtil is the field of HttpStoreComponentView
    Field metasValidation_t:MetasValidation

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MetaView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_MetaView:MetaView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_MetaView()
        Self.metasValidation_t = New MetasValidation.jinit_MetasValidation(Self.getWeblisketSession().getStoreName())
        Return Self
    End Method
    

    Method addDomNodeInterfaces()
        Self.addDomNodeInterface(DomNodeInterface(Self.metasValidation_t))
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Try
            Return Self.metasValidation_t.toXmlNode(document_l)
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
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
End Type

Type MetaView_S
    Global jinst:MetaView_S

    Function jc:MetaView_S()
        If jinst = Null Then
            jinst = New MetaView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

