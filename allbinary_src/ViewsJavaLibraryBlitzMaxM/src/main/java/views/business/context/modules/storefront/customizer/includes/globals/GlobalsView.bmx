' Generated Code Do Not Modify
' package views.business.context.modules.storefront.customizer.includes.globals
' juses HttpStoreComponentView DomNodeInterface LogUtil GlobalsValidation TransformInfoInterface Exception LogConfigTypes LogConfigTypeFactory Node Document

Type GlobalsView Extends HttpStoreComponentView Implements DomNodeInterface
    ' logUtil is the field of HttpStoreComponentView
    Field globalsValidation_t:GlobalsValidation

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GlobalsView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_GlobalsView:GlobalsView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_GlobalsView()
        Self.globalsValidation_t = New GlobalsValidation.jinit_GlobalsValidation(Self.getWeblisketSession().getStoreName())
        Return Self
    End Method
    

    Method addDomNodeInterfaces()
        Self.addDomNodeInterface(DomNodeInterface(Self.globalsValidation_t))
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Try
            Return Self.globalsValidation_t.toXmlNode(document_l)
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

Type GlobalsView_S
    Global jinst:GlobalsView_S

    Function jc:GlobalsView_S()
        If jinst = Null Then
            jinst = New GlobalsView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

