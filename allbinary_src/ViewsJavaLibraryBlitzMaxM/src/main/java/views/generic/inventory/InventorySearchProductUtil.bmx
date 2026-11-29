' Generated Code Do Not Modify
' package views.generic.inventory
' juses LogUtil CommonStrings InventoryEntityFactory InventoryEntity ItemInterface TransformStoreDocumentFactory TransformDocumentInterface BasicItemView BasicArrayListD XmlDocumentHelper StoreTransformer TransformInfoHttpSearch TransformInfoInterface LogConfigTypes LogConfigTypeFactory Exception AbeClientInformationInterface SearchRequest

Type InventorySearchProductUtil Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_InventorySearchProductUtil_t:CommonStrings
    Field ITEM_NOT_FOUND_InventorySearchProductUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InventorySearchProductUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_InventorySearchProductUtil_t = CommonStrings_S.getInstance()
        Self.ITEM_NOT_FOUND_InventorySearchProductUtil = "Item Not Found."
    End Method

    Method jinit_InventorySearchProductUtil:InventorySearchProductUtil()
        Self.jfields_InventorySearchProductUtil()
        Return Self
    End Method
    

    Method getProduct:String(abeClientInformation:AbeClientInformationInterface, searchRequest_l:SearchRequest, product:String)
        Try
            Local inventoryEntityInterface:InventoryEntity = InventoryEntityFactory_S.getInstance().getInventoryEntityInstance()
            Local itemInterface_l:ItemInterface = inventoryEntityInterface.getItem(product)
            If itemInterface_l <> Null Then
                Local viewDocumentInterface:TransformDocumentInterface = TransformStoreDocumentFactory_S.getInstance(searchRequest_l)
                viewDocumentInterface.getBaseNode().appendChild(New BasicItemView.jinit_BasicItemView(itemInterface_l, New BasicArrayListD.jinit_BasicArrayListD()).toXmlNode(viewDocumentInterface.getDoc()))
                Local success:String = XmlDocumentHelper_S.toString(viewDocumentInterface.getDoc())
                Local outputStr:String = New StoreTransformer.jinit_StoreTransformer(abeClientInformation, TransformInfoInterface(New TransformInfoHttpSearch.jinit_TransformInfoHttpSearch(searchRequest_l))).translate(success)
                Return outputStr
            Else
                Return Self.ITEM_NOT_FOUND_InventorySearchProductUtil
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PRODUCTSEARCHLOGGINGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_InventorySearchProductUtil_t.FAILURE, Self, "getProduct", e)
            End If
            Throw New Exception.jinit_Exception("Failed to getProduct")
        End Try
        Return ""
    End Method
End Type

Type InventorySearchProductUtil_S
    Global jinst:InventorySearchProductUtil_S
    Field instance:InventorySearchProductUtil

    Function jc:InventorySearchProductUtil_S()
        If jinst = Null Then
            jinst = New InventorySearchProductUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New InventorySearchProductUtil.jinit_InventorySearchProductUtil()
    End Method
    

    Function getInstance:InventorySearchProductUtil()
        Return InventorySearchProductUtil_S.jc().instance
    End Function
End Type

