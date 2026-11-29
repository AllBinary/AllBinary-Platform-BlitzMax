' Generated Code Do Not Modify
' package views.generic.inventory
' juses HttpStoreComponentView DomNodeInterface LogUtil TransformInfoInterface Exception LogConfigTypes LogConfigTypeFactory InventoryEntityFactory InventoryEntity InventoryData Node StoreFrontFactory BasicArrayList ModDomHelper SearchData JInteger ItemInterface BasicItemView BasicArrayListD Document

Type InventoryView Extends HttpStoreComponentView Implements DomNodeInterface
    ' logUtil is the field of HttpStoreComponentView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InventoryView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_InventoryView:InventoryView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_InventoryView()
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("Starting", Self, "toXmlNode")
            End If
            Local inventoryEntityInterface:InventoryEntity = InventoryEntityFactory_S.getInstance().getInventoryEntityInstance()
            Local inventoryNode:Node = document_l.createElement(InventoryData_S.jc().INVENTORY)
            Local itemVector:BasicArrayList = inventoryEntityInterface.getItems(StoreFrontFactory_S.getInstance(Self.getTransformInfoInterface().getStoreName()))
            inventoryNode.appendChild(ModDomHelper_S.createNameValueNodes(document_l, SearchData_S.jc().TOTAL_NUMBER_ITEMS_ON_THIS_PAGE, New JInteger.jinit_JInteger(itemVector.size()).toString()))
            Local size:Int = itemVector.size()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local itemInterface_l:ItemInterface = ItemInterface(itemVector.get(index))
                If itemInterface_l <> Null Then
                    Local node_l:Node = New BasicItemView.jinit_BasicItemView(itemInterface_l, New BasicArrayListD.jinit_BasicArrayListD()).toXmlNode(document_l)
                    inventoryNode.appendChild(node_l)
                Else
                    Self.logUtil_t.putF("Inventory", Self, "toXmlNode")
                End If
                    index :+ 1
                Wend
            End If
            Return inventoryNode
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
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
            Local error:String = "Failed to view Inventory"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
End Type

Type InventoryView_S
    Global jinst:InventoryView_S

    Function jc:InventoryView_S()
        If jinst = Null Then
            jinst = New InventoryView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

