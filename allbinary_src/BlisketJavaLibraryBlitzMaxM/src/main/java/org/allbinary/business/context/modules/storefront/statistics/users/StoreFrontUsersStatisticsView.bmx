' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefront.statistics.users
' juses DomNodeInterface StoreFrontUsersStatisticsInterface Exception HashMap ModDomHelper StoreFrontUsersStatisticsData Node Document

Type StoreFrontUsersStatisticsView Extends JObject Implements DomNodeInterface
    Field storeFrontUsersStatisticsInterface_StoreFrontUsersStatisticsView_t:StoreFrontUsersStatisticsInterface
    

    Method jinit_StoreFrontUsersStatisticsView:StoreFrontUsersStatisticsView(storeFrontUsersStatisticsInterface_l:StoreFrontUsersStatisticsInterface)
        Self.storeFrontUsersStatisticsInterface_StoreFrontUsersStatisticsView_t = storeFrontUsersStatisticsInterface_l
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local hashMap_l:HashMap = Self.storeFrontUsersStatisticsInterface_StoreFrontUsersStatisticsView_t.toHashMap()
        Local node_l:Node = ModDomHelper_S.createNameValueNodes(document_l, StoreFrontUsersStatisticsData_S.getInstance().NAME, hashMap_l)
        Return node_l
    End Method
End Type

Type StoreFrontUsersStatisticsView_S
    Global jinst:StoreFrontUsersStatisticsView_S

    Function jc:StoreFrontUsersStatisticsView_S()
        If jinst = Null Then
            jinst = New StoreFrontUsersStatisticsView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

