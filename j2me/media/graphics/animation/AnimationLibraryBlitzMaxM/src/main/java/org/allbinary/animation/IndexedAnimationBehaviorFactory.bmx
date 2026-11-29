' Generated Code Do Not Modify
' package org.allbinary.animation
' juses AnimationBehaviorFactory IndexedAnimationBehavior AnimationBehavior

Type IndexedAnimationBehaviorFactory Extends AnimationBehaviorFactory
    Field frameDelayTime:Long
    Field loopTotal:Int
    

    Method jinit_IndexedAnimationBehaviorFactory:IndexedAnimationBehaviorFactory(loopTotal:Int, frameDelayTime:Long)
        Self.jinit_AnimationBehaviorFactory()
        Self.loopTotal = loopTotal
        Self.frameDelayTime = frameDelayTime
        Return Self
    End Method
    

    Method getOrCreateInstance:AnimationBehavior()
        Return New IndexedAnimationBehavior.jinit_IndexedAnimationBehavior(Self.loopTotal, Self.frameDelayTime)
    End Method
End Type

Type IndexedAnimationBehaviorFactory_S
    Global jinst:IndexedAnimationBehaviorFactory_S

    Function jc:IndexedAnimationBehaviorFactory_S()
        If jinst = Null Then
            jinst = New IndexedAnimationBehaviorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

