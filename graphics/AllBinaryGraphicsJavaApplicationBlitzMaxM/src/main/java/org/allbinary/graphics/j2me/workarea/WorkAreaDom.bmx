' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea
' juses BasicArrayList NodeList Exception DomHelper Node Document

Type WorkAreaDom Extends JObject
    Field name_WorkAreaDom:String
    Field canvasNodeList_WorkAreaDom:BasicArrayList
    

    Method jinit_WorkAreaDom:WorkAreaDom(document_l:Document)
        Local workAreaNodeList:NodeList = document_l.getElementsByTagName(WorkAreaDom_S.jc().WORKAREA)
        If workAreaNodeList <> Null Then
            Local numberOfworkAreas:Int = workAreaNodeList.getLength()
            If numberOfworkAreas = 1 Then
                Local numberOfNodes:Int = workAreaNodeList.getLength()
                Local nameNode:Node = DomHelper_S.getInstance().searchNodeList(WorkAreaDom_S.jc().NAME, workAreaNodeList.item(0).getChildNodes())
                Local nameTextNode:Node = nameNode.getFirstChild()
                Self.name_WorkAreaDom = nameTextNode.getNodeValue()
            Else
                Throw New Exception.jinit_Exception("Wrong Number of WorkAreas: " + String(numberOfworkAreas))
            End If
            Self.canvasNodeList_WorkAreaDom = DomHelper_S.getInstance().getChildrenWithoutTextNodes(WorkAreaDom_S.jc().FRAMES, workAreaNodeList.item(0).getChildNodes())
        Else
            Throw New Exception.jinit_Exception("workArea Node Not Found")
        End If
        Return Self
    End Method
    

    Method getName:String()
        Return Self.name_WorkAreaDom
    End Method
    

    Method getCanvasNodes:BasicArrayList()
        Return Self.canvasNodeList_WorkAreaDom
    End Method
End Type

Type WorkAreaDom_S
    Global jinst:WorkAreaDom_S
    Field WORKAREA:String
    Field NAME:String
    Field FRAMES:String

    Function jc:WorkAreaDom_S()
        If jinst = Null Then
            jinst = New WorkAreaDom_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.WORKAREA = "workArea"
        Self.NAME = "name"
        Self.FRAMES = "frames"
    End Method
End Type

