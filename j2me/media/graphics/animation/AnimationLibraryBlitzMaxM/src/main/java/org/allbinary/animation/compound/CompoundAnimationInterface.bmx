' Generated Code Do Not Modify
' package org.allbinary.animation.compound
' juses AnimationInterface IndexedAnimation

Interface CompoundAnimationInterface Extends AnimationInterface
    Method nextAnimation()
    Method previousAnimation()
    Method setAnimation(index:Int)
    Method getCurrentAnimation:IndexedAnimation()
End Interface

Type CompoundAnimationInterface_S
    Global jinst:CompoundAnimationInterface_S

    Function jc:CompoundAnimationInterface_S()
        If jinst = Null Then
            jinst = New CompoundAnimationInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

