' Generated Code Do Not Modify
' package org.allbinary.animation
' juses AnimationInterface SequenceInterface

Interface SequentialAnimationInterface Extends AnimationInterface, SequenceInterface
    Method getSize:Int()
    Method previousFrame()
End Interface

Type SequentialAnimationInterface_S
    Global jinst:SequentialAnimationInterface_S

    Function jc:SequentialAnimationInterface_S()
        If jinst = Null Then
            jinst = New SequentialAnimationInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

