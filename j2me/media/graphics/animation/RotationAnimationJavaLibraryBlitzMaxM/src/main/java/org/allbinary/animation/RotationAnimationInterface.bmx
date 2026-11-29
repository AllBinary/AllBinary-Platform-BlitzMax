' Generated Code Do Not Modify
' package org.allbinary.animation
' juses IndexedAnimationInterface DirectionalInterface AngleInfo

Interface RotationAnimationInterface Extends IndexedAnimationInterface, DirectionalInterface
    Method getAngleInfoP:AngleInfo()
    Method nextRotation()
    Method previousRotation()
End Interface

Type RotationAnimationInterface_S
    Global jinst:RotationAnimationInterface_S

    Function jc:RotationAnimationInterface_S()
        If jinst = Null Then
            jinst = New RotationAnimationInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

