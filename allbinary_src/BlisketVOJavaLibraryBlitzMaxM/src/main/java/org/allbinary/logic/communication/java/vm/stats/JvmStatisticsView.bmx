' Generated Code Do Not Modify
' package org.allbinary.logic.communication.java.vm.stats
' juses JvmStatisticsMapping DomNodeInterface HashMap ModDomHelper JvmStatisticsData Node Document Exception

Type JvmStatisticsView Extends JvmStatisticsMapping Implements DomNodeInterface
    

    Method jinit_JvmStatisticsView:JvmStatisticsView()
        Self.jinit_JvmStatisticsMapping()
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local hashMap_l:HashMap = Self.toHashMap()
        Local node_l:Node = ModDomHelper_S.createNameValueNodes(document_l, JvmStatisticsData_S.jc().NAME, hashMap_l)
        Return node_l
    End Method
End Type

Type JvmStatisticsView_S
    Global jinst:JvmStatisticsView_S

    Function jc:JvmStatisticsView_S()
        If jinst = Null Then
            jinst = New JvmStatisticsView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

