' Generated Code Do Not Modify
' package views.generic.address.shipping
' juses HttpStoreComponentView DomNodeInterface LogUtil HttpServletRequest StreetAddress TransformInfoHttpInterface TransformInfoInterface Exception StreetAddressData Node LogConfigTypes LogConfigTypeFactory Document StatesView

Type ShippingAddressView Extends HttpStoreComponentView Implements DomNodeInterface
    ' logUtil is the field of HttpStoreComponentView
    Field request_ShippingAddressView:HttpServletRequest
    Field streetAddress_t:StreetAddress

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ShippingAddressView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ShippingAddressView:ShippingAddressView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_ShippingAddressView()
        Local httpTransformInfoInterface:TransformInfoHttpInterface = TransformInfoHttpInterface(Self.getTransformInfoInterface())
        Self.request_ShippingAddressView = HttpServletRequest(httpTransformInfoInterface.getPageContext().getRequest())
        Return Self
    End Method
    

    Method getRequest:HttpServletRequest()
        Return Self.request_ShippingAddressView
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Try
            Local formNode:Node = document_l.createElement(StreetAddressData_S.jc().FORM)
            formNode.appendChild(Self.streetAddress_t.toXmlNode(document_l))
            Return formNode
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().XSLLOGGINGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "toXmlNode", e)
            End If
            Throw e
        End Try
        Return Null
    End Method
    

    Method addDomNodeInterfaces()
        Self.addDomNodeInterface(DomNodeInterface(Self))
        Self.addDomNodeInterface(DomNodeInterface(New StatesView.jinit_StatesView()))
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

Type ShippingAddressView_S
    Global jinst:ShippingAddressView_S

    Function jc:ShippingAddressView_S()
        If jinst = Null Then
            jinst = New ShippingAddressView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

