' Generated Code Do Not Modify
' package org.allbinary.animation
' juses LocationPaintableInterface Exception Graphics

Interface AnimationInterface Extends LocationPaintableInterface
    Method nextFrame()
    Method paintThreedXYZ(graphics_l:Graphics, x:Int, y:Int, z:Int)
End Interface

Type AnimationInterface_S
    Global jinst:AnimationInterface_S

    Function jc:AnimationInterface_S()
        If jinst = Null Then
            jinst = New AnimationInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

