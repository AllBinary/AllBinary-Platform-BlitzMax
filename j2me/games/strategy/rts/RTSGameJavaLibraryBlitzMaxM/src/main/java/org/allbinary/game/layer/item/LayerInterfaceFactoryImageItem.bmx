' Generated Code Do Not Modify
' package org.allbinary.game.layer.item
' juses ABCustomImageItem Animation LayerInterfaceFactoryInterface Image BasicColor Exception Graphics

Type LayerInterfaceFactoryImageItem Extends ABCustomImageItem
    Field animationArray_LayerInterfaceFactoryImageItem:Animation[]
    Field layerInterfaceFactoryInterface_LayerInterfaceFactoryImageItem_t:LayerInterfaceFactoryInterface
    

    Method jinit_LayerInterfaceFactoryImageItem:LayerInterfaceFactoryImageItem(label:String, img:Image, layout:Int, altText:String, basicColor_l:BasicColor, animationArray:Animation[], layerInterfaceFactoryInterface_l:LayerInterfaceFactoryInterface)
        Self.jinit_ABCustomImageItem(label, img, layout, altText, basicColor_l, 0)
        Self.animationArray_LayerInterfaceFactoryImageItem = animationArray
        Self.layerInterfaceFactoryInterface_LayerInterfaceFactoryImageItem_t = layerInterfaceFactoryInterface_l
        Return Self
    End Method
    

    Method getLayerInterfaceFactoryInterface:LayerInterfaceFactoryInterface()
        Return Self.layerInterfaceFactoryInterface_LayerInterfaceFactoryImageItem_t
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Super.paintXY(graphics_l, x, y)
        If 1 Then
            Local index:Int = Self.animationArray_LayerInterfaceFactoryImageItem.Length
            #jl1
            While JR.preAddI(index, -1) >= 0
            Self.animationArray_LayerInterfaceFactoryImageItem[index].paintXY(graphics_l, x, y)
            Wend
        End If
    End Method
End Type

Type LayerInterfaceFactoryImageItem_S
    Global jinst:LayerInterfaceFactoryImageItem_S

    Function jc:LayerInterfaceFactoryImageItem_S()
        If jinst = Null Then
            jinst = New LayerInterfaceFactoryImageItem_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

