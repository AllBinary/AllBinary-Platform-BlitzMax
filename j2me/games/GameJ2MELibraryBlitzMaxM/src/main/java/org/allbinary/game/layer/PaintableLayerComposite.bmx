' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses Paintable ABLayer Graphics PaintableInterface

Type PaintableLayerComposite Extends Paintable
    Field paintableArray_PaintableLayerComposite:ABLayer[]
    

    Method jinit_PaintableLayerComposite:PaintableLayerComposite(paintableArray:ABLayer[])
        Self.jinit_Paintable()
        Self.paintableArray_PaintableLayerComposite = paintableArray
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
        If 1 Then
            Local index:Int = Self.paintableArray_PaintableLayerComposite.Length
            #jl1
            While JR.preAddI(index, -1) >= 0
            Self.paintableArray_PaintableLayerComposite[index].paint(graphics_l)
            Wend
        End If
    End Method
    

    Method paintThreed(graphics_l:Graphics)
        Local paintableInterface_l:PaintableInterface
        If 1 Then
            Local index:Int = Self.paintableArray_PaintableLayerComposite.Length
            #jl2
            While JR.preAddI(index, -1) >= 0
            paintableInterface_l = PaintableInterface(Self.paintableArray_PaintableLayerComposite[index])
            paintableInterface_l.paintThreed(graphics_l)
            Wend
        End If
    End Method
End Type

Type PaintableLayerComposite_S
    Global jinst:PaintableLayerComposite_S

    Function jc:PaintableLayerComposite_S()
        If jinst = Null Then
            jinst = New PaintableLayerComposite_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

