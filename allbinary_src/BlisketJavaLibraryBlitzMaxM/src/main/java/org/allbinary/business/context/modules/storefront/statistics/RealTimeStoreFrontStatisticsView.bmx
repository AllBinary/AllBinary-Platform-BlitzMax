' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefront.statistics
' juses DomNodeInterface StoreFrontStatisticsInterface UserRole Exception StoreFrontStatisticsData Node StoreFrontAdvertisementsStatisticsInterface StoreFrontAdvertisementsStatisticsView StoreFrontInventoryStatisticsInterface StoreFrontInventoryStatisticsView StoreFrontOrdersHistoryStatisticsInterface StoreFrontOrdersHistoryStatisticsView UserRoleFactory StoreFrontUsersStatisticsInterface StoreFrontUsersStatisticsView Document

Type RealTimeStoreFrontStatisticsView Extends JObject Implements DomNodeInterface
    Field storeFrontStatisticsInterface_RealTimeStoreFrontStatisticsView_t:StoreFrontStatisticsInterface
    Field userRole_RealTimeStoreFrontStatisticsView_t:UserRole
    

    Method jinit_RealTimeStoreFrontStatisticsView:RealTimeStoreFrontStatisticsView(storeFrontStatisticsInterface_l:StoreFrontStatisticsInterface, userRole_l:UserRole)
        Self.storeFrontStatisticsInterface_RealTimeStoreFrontStatisticsView_t = storeFrontStatisticsInterface_l
        Self.userRole_RealTimeStoreFrontStatisticsView_t = userRole_l
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = document_l.createElement(StoreFrontStatisticsData_S.getInstance().NAME)
        Local storeFrontAdvertisementsStatisticsInterface_l:StoreFrontAdvertisementsStatisticsInterface = Self.storeFrontStatisticsInterface_RealTimeStoreFrontStatisticsView_t.getAdvertisements()
        Local storeFrontAdvertisementsStatisticsDomNodeInterface:DomNodeInterface = New StoreFrontAdvertisementsStatisticsView.jinit_StoreFrontAdvertisementsStatisticsView(storeFrontAdvertisementsStatisticsInterface_l)
        node_l.appendChild(storeFrontAdvertisementsStatisticsDomNodeInterface.toXmlNode(document_l))
        Local storeFrontInventoryStatisticsInterface_l:StoreFrontInventoryStatisticsInterface = Self.storeFrontStatisticsInterface_RealTimeStoreFrontStatisticsView_t.getInventory()
        Local storeFrontInventoryStatisticsDomNodeInterface:DomNodeInterface = New StoreFrontInventoryStatisticsView.jinit_StoreFrontInventoryStatisticsView(storeFrontInventoryStatisticsInterface_l)
        node_l.appendChild(storeFrontInventoryStatisticsDomNodeInterface.toXmlNode(document_l))
        Local storeFrontOrdersHistoryStatisticsInterface_l:StoreFrontOrdersHistoryStatisticsInterface = Self.storeFrontStatisticsInterface_RealTimeStoreFrontStatisticsView_t.getOrders()
        Local storeFrontOrdersHistoryStatisticsDomNodeInterface:DomNodeInterface = New StoreFrontOrdersHistoryStatisticsView.jinit_StoreFrontOrdersHistoryStatisticsView(storeFrontOrdersHistoryStatisticsInterface_l)
        node_l.appendChild(storeFrontOrdersHistoryStatisticsDomNodeInterface.toXmlNode(document_l))
        If Self.userRole_RealTimeStoreFrontStatisticsView_t = UserRoleFactory_S.getInstance().ADMINISTRATOR Then
            Local storeFrontUsersStatisticsInterface_l:StoreFrontUsersStatisticsInterface = Self.storeFrontStatisticsInterface_RealTimeStoreFrontStatisticsView_t.getUsers()
            Local storeFrontUsersStatisticsDomNodeInterface:DomNodeInterface = New StoreFrontUsersStatisticsView.jinit_StoreFrontUsersStatisticsView(storeFrontUsersStatisticsInterface_l)
            node_l.appendChild(storeFrontUsersStatisticsDomNodeInterface.toXmlNode(document_l))
        End If
        Return node_l
    End Method
End Type

Type RealTimeStoreFrontStatisticsView_S
    Global jinst:RealTimeStoreFrontStatisticsView_S

    Function jc:RealTimeStoreFrontStatisticsView_S()
        If jinst = Null Then
            jinst = New RealTimeStoreFrontStatisticsView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

