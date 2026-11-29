' Generated Code Do Not Modify
' package views.generic.basket
' juses HttpStoreComponentView DomNodeInterface LogUtil HttpServletRequest TransformInfoInterface Exception InventoryEntityFactory InventoryEntity BasketInterface BasketData Node HashMap Set ItemInterface BasicItemView BasicArrayListD ModDomHelper Money SearchData LogConfigTypes LogConfigTypeFactory Document

Type BasketView Extends HttpStoreComponentView Implements DomNodeInterface
    ' logUtil is the field of HttpStoreComponentView
    Field request_BasketView:HttpServletRequest

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasketView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_BasketView:BasketView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_BasketView()
        Self.request_BasketView = HttpServletRequest(Self.getPageContext().getRequest())
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Try
            Local inventoryEntity_l:InventoryEntity = InventoryEntityFactory_S.getInstance().getInventoryEntityInstance()
            Local basketInterface_l:BasketInterface = Self.getWeblisketSession().getOrder().getBasket()
            Local basketNode:Node = document_l.createElement(BasketData_S.jc().BASKET)
            Local itemsAndNumberInBasket:HashMap = basketInterface_l.getItems()
            Local numberOfResults:Int = 1
            Local items:Set = itemsAndNumberInBasket.keySet()
            Local productArray:Object[] = items.toArray()
            Local size:Int = productArray.Length
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local product:String = JR.newString(String(productArray[index]))
                Local itemInterface_l:ItemInterface = inventoryEntity_l.getItem(product)
                If itemInterface_l <> Null Then
                    Local basicItemView_l:BasicItemView = New BasicItemView.jinit_BasicItemView(itemInterface_l, New BasicArrayListD.jinit_BasicArrayListD())
                    Local node_l:Node = basicItemView_l.toXmlNode(document_l)
                    Local numberInBasket:String = basketInterface_l.getNumberOf(product).toString()
                    node_l.appendChild(ModDomHelper_S.createNameValueNodes(document_l, BasketData_S.jc().ITEMTOTALINBASKET, numberInBasket))
                    Local itemPrice:Money = itemInterface_l.getPrice()
                    Local itemTotal:Money = New Money.jinit_Money(itemPrice)
                    itemTotal.multiply(basketInterface_l.getNumberOf(product).intValue())
                    node_l.appendChild(ModDomHelper_S.createNameValueNodes(document_l, BasketData_S.jc().ITEMTOTAL, itemTotal.toString()))
                    basketNode.appendChild(node_l)
                Else
                    Self.logUtil_t.putF("Product Failed: " + product, Self, "toXmlNode")
                End If
                numberOfResults :+ 1
                    index :+ 1
                Wend
            End If
            Local totalNumberNode:Node = document_l.createElement(SearchData_S.jc().TOTAL_NUMBER_ITEMS)
            Local totalNumberTextNode:Node = document_l.createTextNode(basketInterface_l.getNumberOfItems().toString())
            totalNumberNode.appendChild(totalNumberTextNode)
            Local totalWeightNode:Node = document_l.createElement(BasketData_S.jc().TOTALWEIGHT)
            Local totalWeightTextNode:Node = document_l.createTextNode(basketInterface_l.getTotalWeight())
            totalWeightNode.appendChild(totalWeightTextNode)
            Local subTotalNode:Node = document_l.createElement(BasketData_S.jc().SUBTOTAL)
            Local subTotalTextNode:Node = document_l.createTextNode(basketInterface_l.getSubTotal().toString())
            subTotalNode.appendChild(subTotalTextNode)
            basketNode.appendChild(totalNumberNode)
            basketNode.appendChild(totalWeightNode)
            basketNode.appendChild(subTotalNode)
            Return basketNode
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

Type BasketView_S
    Global jinst:BasketView_S

    Function jc:BasketView_S()
        If jinst = Null Then
            jinst = New BasketView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

