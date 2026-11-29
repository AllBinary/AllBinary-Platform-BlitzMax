' Generated Code Do Not Modify
' package views.generic.shipping
' juses HttpStoreComponentView DomNodeInterface LogUtil ShippingMethods StoreFrontInterface StoreFrontFactory TransformInfoInterface Exception ShippingMethodsData Node OrderInterface BasketInterface ShippingAddressesEntityFactory StreetAddressesEntityInterface StreetAddress BasicArrayList ShippingInterface Money TaxFactory JFloat ModDomHelper EntryData LogConfigTypes LogConfigTypeFactory Document

Type ShippingMethodsView Extends HttpStoreComponentView Implements DomNodeInterface
    ' logUtil is the field of HttpStoreComponentView
    Field shippingMethods_ShippingMethodsView_t:ShippingMethods
    Field storeFrontInterface_ShippingMethodsView_t:StoreFrontInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ShippingMethodsView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ShippingMethodsView:ShippingMethodsView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_ShippingMethodsView()
        Self.storeFrontInterface_ShippingMethodsView_t = StoreFrontFactory_S.getInstance(Self.getTransformInfoInterface().getStoreName())
        Self.shippingMethods_ShippingMethodsView_t = New ShippingMethods.jinit_ShippingMethods(Self.abeClientInformation, Self.storeFrontInterface_ShippingMethodsView_t)
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Try
            Local shippingMethodsNode:Node = document_l.createElement(ShippingMethodsData_S.jc().SHIPPINGMETHODSORDERSUMMARIES)
            Local order:OrderInterface = Self.getWeblisketSession().getOrder()
            Local basket:BasketInterface = Self.getWeblisketSession().getOrder().getBasket()
            Local shippingAddressesEntityInterface:StreetAddressesEntityInterface = ShippingAddressesEntityFactory_S.getInstance().getInstance(Self.getWeblisketSession().getUserName())
            Local streetAddress_l:StreetAddress = shippingAddressesEntityInterface.getDefault()
            Local shippingVector:BasicArrayList = Self.shippingMethods_ShippingMethodsView_t.get()
            Local size:Int = shippingVector.size()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local shippingMethodNode:Node = document_l.createElement(ShippingMethodsData_S.jc().SHIPPINGMETHODORDERSUMMARY)
                Local shipping:ShippingInterface = ShippingInterface(shippingVector.get(index))
                Local shippingView:DomNodeInterface = DomNodeInterface(shipping)
                shippingMethodNode.appendChild(shippingView.toXmlNode(document_l))
                Local shippingCost:Money = shipping.getCost(order)
                Local subTotal:Money = basket.getSubTotal()
                Local taxRate:JFloat = TaxFactory_S.getInstance().getInstance(Self.abeClientInformation, Self.storeFrontInterface_ShippingMethodsView_t).getTaxRate(streetAddress_l, Self.storeFrontInterface_ShippingMethodsView_t)
                Local tax:Money = New Money.jinit_Money()
                Local total:Money = New Money.jinit_Money()
                total.add(shippingCost.toString())
                total.add(subTotal.toString())
                tax.add(total.toString())
                tax.multiply(taxRate)
                total.add(tax.toString())
                shippingMethodNode.appendChild(ModDomHelper_S.createNameValueNodes(document_l, ShippingMethodsData_S.jc().SHIPPINGCOST, shippingCost.toString()))
                shippingMethodNode.appendChild(ModDomHelper_S.createNameValueNodes(document_l, ShippingMethodsData_S.jc().TAXRATE, taxRate.toString()))
                shippingMethodNode.appendChild(ModDomHelper_S.createNameValueNodes(document_l, ShippingMethodsData_S.jc().SUBTOTAL, subTotal.toString()))
                shippingMethodNode.appendChild(ModDomHelper_S.createNameValueNodes(document_l, ShippingMethodsData_S.jc().TAX, tax.toString()))
                shippingMethodNode.appendChild(ModDomHelper_S.createNameValueNodes(document_l, ShippingMethodsData_S.jc().TOTAL, total.toString()))
                shippingMethodNode.appendChild(ModDomHelper_S.createNameValueNodes(document_l, EntryData_S.getInstance().DEFAULT_, Self.shippingMethods_ShippingMethodsView_t.getDefault().getName()))
                shippingMethodsNode.appendChild(shippingMethodNode)
                    index :+ 1
                Wend
            End If
            Return shippingMethodsNode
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
            Local error:String = "Failed to view ShippingMethods"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
End Type

Type ShippingMethodsView_S
    Global jinst:ShippingMethodsView_S

    Function jc:ShippingMethodsView_S()
        If jinst = Null Then
            jinst = New ShippingMethodsView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

