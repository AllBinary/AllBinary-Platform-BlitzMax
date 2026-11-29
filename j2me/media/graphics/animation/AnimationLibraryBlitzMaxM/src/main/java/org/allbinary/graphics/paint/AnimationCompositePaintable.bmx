' Generated Code Do Not Modify
' package org.allbinary.graphics.paint
' juses InitUpdatePaintable Animation Graphics

Type AnimationCompositePaintable Extends InitUpdatePaintable
    Field animationInterface_AnimationCompositePaintable:Animation
    

    Method jinit_AnimationCompositePaintable:AnimationCompositePaintable(animationInterface:Animation)
        Self.jinit_InitUpdatePaintable()
        Self.animationInterface_AnimationCompositePaintable = animationInterface
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.animationInterface_AnimationCompositePaintable.paintXY(graphics_l, 0, 0)
    End Method
    

    Method paintThreed(graphics_l:Graphics)
        Self.animationInterface_AnimationCompositePaintable.paintThreedXYZ(graphics_l, 0, 0, 0)
    End Method
End Type

Type AnimationCompositePaintable_S
    Global jinst:AnimationCompositePaintable_S

    Function jc:AnimationCompositePaintable_S()
        If jinst = Null Then
            jinst = New AnimationCompositePaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

