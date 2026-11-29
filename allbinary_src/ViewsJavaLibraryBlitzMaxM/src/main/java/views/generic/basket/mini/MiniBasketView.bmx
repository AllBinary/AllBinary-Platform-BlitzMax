' Generated Code Do Not Modify
' package views.generic.basket.mini
' juses HttpStoreComponentView DomNodeInterface LogUtil TransformInfoInterface Exception BasketInterface BasketData Node SearchData LogConfigTypes LogConfigTypeFactory Document

Type MiniBasketView Extends HttpStoreComponentView Implements DomNodeInterface
    ' logUtil is the field of HttpStoreComponentView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MiniBasketView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_MiniBasketView:MiniBasketView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_MiniBasketView()
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Try
            Local basketInterface_l:BasketInterface = Self.getWeblisketSession().getOrder().getBasket()
            Local basketNode:Node = document_l.createElement(BasketData_S.jc().BASKET)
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

Type MiniBasketView_S
    Global jinst:MiniBasketView_S

    Function jc:MiniBasketView_S()
        If jinst = Null Then
            jinst = New MiniBasketView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

