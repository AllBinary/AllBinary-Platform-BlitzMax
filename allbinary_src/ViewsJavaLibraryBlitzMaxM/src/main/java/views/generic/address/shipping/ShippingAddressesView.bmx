' Generated Code Do Not Modify
' package views.generic.address.shipping
' juses HttpStoreComponentView DomNodeInterface LogUtil HttpServletRequest BasicArrayList TransformInfoHttpInterface TransformInfoInterface Exception ShippingAddressData Node StreetAddress ModDomHelper StreetAddressData JInteger LogConfigTypes LogConfigTypeFactory Document

Type ShippingAddressesView Extends HttpStoreComponentView Implements DomNodeInterface
    ' logUtil is the field of HttpStoreComponentView
    Field request_ShippingAddressesView:HttpServletRequest
    Field streetAddressList:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ShippingAddressesView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ShippingAddressesView:ShippingAddressesView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_ShippingAddressesView()
        Local httpTransformInfoInterface:TransformInfoHttpInterface = TransformInfoHttpInterface(Self.getTransformInfoInterface())
        Self.request_ShippingAddressesView = HttpServletRequest(httpTransformInfoInterface.getPageContext().getRequest())
        Return Self
    End Method
    

    Method getRequest:HttpServletRequest()
        Return Self.request_ShippingAddressesView
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Try
            Local billingAddressesNode:Node = document_l.createElement(ShippingAddressData_S.jc().MULTIPLE)
            Local size:Int = Self.streetAddressList.size()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local streetAddress_l:StreetAddress = StreetAddress(Self.streetAddressList.get(index))
                billingAddressesNode.appendChild(streetAddress_l.toXmlNode(document_l))
                    index :+ 1
                Wend
            End If
            billingAddressesNode.appendChild(ModDomHelper_S.createNameValueNodes(document_l, StreetAddressData_S.jc().NUMBEROFADDRESSES, New JInteger.jinit_JInteger(Self.streetAddressList.size()).toString()))
            Return billingAddressesNode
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

Type ShippingAddressesView_S
    Global jinst:ShippingAddressesView_S

    Function jc:ShippingAddressesView_S()
        If jinst = Null Then
            jinst = New ShippingAddressesView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

