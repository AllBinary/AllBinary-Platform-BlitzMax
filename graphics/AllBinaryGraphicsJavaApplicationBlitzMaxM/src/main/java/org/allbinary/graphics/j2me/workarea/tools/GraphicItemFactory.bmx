' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.tools
' juses HashMap SelectionToolFactory GraphicsItemInterfaceFactoryInterface StdUtil LinesGraphicItem LinesGraphicItemFactory LOGGING GraphicItemBuilder Node GraphicItemInterface BasicArrayList Exception

Type GraphicItemFactory Extends JObject
    Field graphicItems_GraphicItemFactory:HashMap
    Field DEFAULT__GraphicItemFactory:GraphicsItemInterfaceFactoryInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GraphicItemFactory()
        Self.DEFAULT__GraphicItemFactory = New SelectionToolFactory.jinit_SelectionToolFactory()
    End Method
    

    Method jinit_GraphicItemFactory:GraphicItemFactory()
        Self.jfields_GraphicItemFactory()
        Self.graphicItems_GraphicItemFactory = StdUtil_S.getInstance().createHashMap()
        Self.graphicItems_GraphicItemFactory.put(LinesGraphicItem_S.getStaticName(), New LinesGraphicItemFactory.jinit_LinesGraphicItemFactory())
        Return Self
    End Method
    

    Method getInstance:GraphicsItemInterfaceFactoryInterface(itemName:String)
        Local graphicsItemInterfaceFactoryInterface_l:GraphicsItemInterfaceFactoryInterface = GraphicsItemInterfaceFactoryInterface(Self.graphicItems_GraphicItemFactory.get(itemName))
        If graphicsItemInterfaceFactoryInterface_l = Null Then
            graphicsItemInterfaceFactoryInterface_l = Self.DEFAULT__GraphicItemFactory
        End If
        Return graphicsItemInterfaceFactoryInterface_l
    End Method
    

    Method getInstance:HashMap(graphicItemNodeList:BasicArrayList)
        Local numberOfItems:Int = graphicItemNodeList.size()
        Local graphicItemHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
        If LOGGING_S.contains(LOGGING_S.jc().MENUEVENT) Then
        End If
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < numberOfItems
            Local graphicItem:GraphicItemInterface = GraphicItemBuilder_S.getInstance(Node(graphicItemNodeList.get(index)))
            graphicItemHashMap.put(graphicItem.getTreeNode(), graphicItem)
                index :+ 1
            Wend
        End If
        Return graphicItemHashMap
    End Method
End Type

Type GraphicItemFactory_S
    Global jinst:GraphicItemFactory_S
    Field instance:GraphicItemFactory

    Function jc:GraphicItemFactory_S()
        If jinst = Null Then
            jinst = New GraphicItemFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GraphicItemFactory.jinit_GraphicItemFactory()
    End Method
    

    Function getInstance:GraphicItemFactory()
        Return GraphicItemFactory_S.jc().instance
    End Function
End Type

