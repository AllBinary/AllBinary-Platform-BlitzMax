' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefront.statistics.inventory
' juses DomNodeInterface StoreFrontInventoryStatisticsInterface Exception HashMap ModDomHelper StoreFrontInventoryStatisticsData Node Document

Type StoreFrontInventoryStatisticsView Extends JObject Implements DomNodeInterface
    Field storeFrontInventoryStatisticsInterface_StoreFrontInventoryStatisticsView_t:StoreFrontInventoryStatisticsInterface
    

    Method jinit_StoreFrontInventoryStatisticsView:StoreFrontInventoryStatisticsView(storeFrontInventoryStatisticsInterface_l:StoreFrontInventoryStatisticsInterface)
        Self.storeFrontInventoryStatisticsInterface_StoreFrontInventoryStatisticsView_t = storeFrontInventoryStatisticsInterface_l
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local hashMap_l:HashMap = Self.storeFrontInventoryStatisticsInterface_StoreFrontInventoryStatisticsView_t.toHashMap()
        Local node_l:Node = ModDomHelper_S.createNameValueNodes(document_l, StoreFrontInventoryStatisticsData_S.getInstance().NAME, hashMap_l)
        Return node_l
    End Method
End Type

Type StoreFrontInventoryStatisticsView_S
    Global jinst:StoreFrontInventoryStatisticsView_S

    Function jc:StoreFrontInventoryStatisticsView_S()
        If jinst = Null Then
            jinst = New StoreFrontInventoryStatisticsView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

