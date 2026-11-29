' Generated Code Do Not Modify
' package org.allbinary.animation
' juses AnimationBehavior

Type IndexedAnimationBehavior Extends AnimationBehavior
    Field frameDelayTime:Long
    Field loopTotal:Int
    Field elapsedTime:Long
    Field loopIndex:Int
    

    Method jinit_IndexedAnimationBehavior:IndexedAnimationBehavior(loopTotal:Int, frameDelayTime:Long)
        Self.jinit_AnimationBehavior()
        Self.loopTotal = loopTotal
        Self.frameDelayTime = frameDelayTime
        Return Self
    End Method
    

    Method reset()
        Self.loopIndex = 0
    End Method
End Type

Type IndexedAnimationBehavior_S
    Global jinst:IndexedAnimationBehavior_S

    Function jc:IndexedAnimationBehavior_S()
        If jinst = Null Then
            jinst = New IndexedAnimationBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

