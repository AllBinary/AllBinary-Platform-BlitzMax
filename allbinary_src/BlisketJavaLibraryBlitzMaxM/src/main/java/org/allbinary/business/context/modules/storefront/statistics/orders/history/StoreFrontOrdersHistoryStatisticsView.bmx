' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefront.statistics.orders.history
' juses DomNodeInterface StoreFrontOrdersHistoryStatisticsInterface Exception HashMap ModDomHelper StoreFrontOrdersHistoryStatisticsData Node Document

Type StoreFrontOrdersHistoryStatisticsView Extends JObject Implements DomNodeInterface
    Field storeFrontOrdersHistoryStatisticsInterface_StoreFrontOrdersHistoryStatisticsView_t:StoreFrontOrdersHistoryStatisticsInterface
    

    Method jinit_StoreFrontOrdersHistoryStatisticsView:StoreFrontOrdersHistoryStatisticsView(storeFrontOrdersHistoryStatisticsInterface_l:StoreFrontOrdersHistoryStatisticsInterface)
        Self.storeFrontOrdersHistoryStatisticsInterface_StoreFrontOrdersHistoryStatisticsView_t = storeFrontOrdersHistoryStatisticsInterface_l
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local hashMap_l:HashMap = Self.storeFrontOrdersHistoryStatisticsInterface_StoreFrontOrdersHistoryStatisticsView_t.toHashMap()
        Local node_l:Node = ModDomHelper_S.createNameValueNodes(document_l, StoreFrontOrdersHistoryStatisticsData_S.getInstance().NAME, hashMap_l)
        Return node_l
    End Method
End Type

Type StoreFrontOrdersHistoryStatisticsView_S
    Global jinst:StoreFrontOrdersHistoryStatisticsView_S

    Function jc:StoreFrontOrdersHistoryStatisticsView_S()
        If jinst = Null Then
            jinst = New StoreFrontOrdersHistoryStatisticsView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

