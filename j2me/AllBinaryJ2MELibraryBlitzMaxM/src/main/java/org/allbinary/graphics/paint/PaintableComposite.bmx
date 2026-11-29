' Generated Code Do Not Modify
' package org.allbinary.graphics.paint
' juses Paintable PaintableInterface Graphics

Type PaintableComposite Extends Paintable
    Field paintableArray_PaintableComposite:PaintableInterface[]
    

    Method jinit_PaintableComposite:PaintableComposite(paintableArray:PaintableInterface[])
        Self.jinit_Paintable()
        Self.paintableArray_PaintableComposite = paintableArray
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
        If 1 Then
            Local index:Int = Self.paintableArray_PaintableComposite.Length - 1
            #jl1
            While index >= 0
            Self.paintableArray_PaintableComposite[index].paint(graphics_l)
                index :- 1
            Wend
        End If
    End Method
    

    Method paintThreed(graphics_l:Graphics)
        If 1 Then
            Local index:Int = Self.paintableArray_PaintableComposite.Length - 1
            #jl2
            While index >= 0
            Self.paintableArray_PaintableComposite[index].paintThreed(graphics_l)
                index :- 1
            Wend
        End If
    End Method
End Type

Type PaintableComposite_S
    Global jinst:PaintableComposite_S

    Function jc:PaintableComposite_S()
        If jinst = Null Then
            jinst = New PaintableComposite_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

