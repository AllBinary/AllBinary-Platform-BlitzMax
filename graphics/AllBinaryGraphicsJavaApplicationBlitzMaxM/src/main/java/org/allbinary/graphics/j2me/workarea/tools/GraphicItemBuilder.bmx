' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.tools
' juses PointsDomUtil Exception LinesGraphicItem GraphicItemInterface Node

Type GraphicItemBuilder Extends JObject
    

    Method jinit_GraphicItemBuilder:GraphicItemBuilder()
        Return Self
    End Method
End Type

Type GraphicItemBuilder_S
    Global jinst:GraphicItemBuilder_S

    Function jc:GraphicItemBuilder_S()
        If jinst = Null Then
            jinst = New GraphicItemBuilder_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:GraphicItemInterface(node_l:Node)
        Local graphicItemName:String = node_l.getNodeName()
        If (graphicItemName).Compare(PointsDomUtil_S.getInstance().LINES) = 0 Then
            Return New LinesGraphicItem.jinit_LinesGraphicItem(node_l)
        Else
            Throw New Exception.jinit_Exception("Graphic Item Does Not Exist: " + graphicItemName)
        End If
        Return Null
    End Function
End Type

