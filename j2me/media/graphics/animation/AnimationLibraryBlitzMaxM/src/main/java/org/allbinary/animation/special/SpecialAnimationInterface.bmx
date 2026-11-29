' Generated Code Do Not Modify
' package org.allbinary.animation.special
' juses IndexedAnimationInterface

Interface SpecialAnimationInterface Extends IndexedAnimationInterface
    Method setLastFrame()
    Method isComplete:Int()
End Interface

Type SpecialAnimationInterface_S
    Global jinst:SpecialAnimationInterface_S

    Function jc:SpecialAnimationInterface_S()
        If jinst = Null Then
            jinst = New SpecialAnimationInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

