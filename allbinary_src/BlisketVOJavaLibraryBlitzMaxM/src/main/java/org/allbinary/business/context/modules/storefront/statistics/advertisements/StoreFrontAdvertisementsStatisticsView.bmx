' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefront.statistics.advertisements
' juses DomNodeInterface StoreFrontAdvertisementsStatisticsInterface Exception HashMap ModDomHelper StoreFrontAdvertisementsStatisticsData Node Document

Type StoreFrontAdvertisementsStatisticsView Extends JObject Implements DomNodeInterface
    Field storeFrontAdvertisementsStatisticsInterface_StoreFrontAdvertisementsStatisticsView_t:StoreFrontAdvertisementsStatisticsInterface
    

    Method jinit_StoreFrontAdvertisementsStatisticsView:StoreFrontAdvertisementsStatisticsView(storeFrontAdvertisementsStatisticsInterface_l:StoreFrontAdvertisementsStatisticsInterface)
        Self.storeFrontAdvertisementsStatisticsInterface_StoreFrontAdvertisementsStatisticsView_t = storeFrontAdvertisementsStatisticsInterface_l
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local hashMap_l:HashMap = Self.storeFrontAdvertisementsStatisticsInterface_StoreFrontAdvertisementsStatisticsView_t.toHashMap()
        Local node_l:Node = ModDomHelper_S.createNameValueNodes(document_l, StoreFrontAdvertisementsStatisticsData_S.getInstance().NAME, hashMap_l)
        Return node_l
    End Method
End Type

Type StoreFrontAdvertisementsStatisticsView_S
    Global jinst:StoreFrontAdvertisementsStatisticsView_S

    Function jc:StoreFrontAdvertisementsStatisticsView_S()
        If jinst = Null Then
            jinst = New StoreFrontAdvertisementsStatisticsView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

