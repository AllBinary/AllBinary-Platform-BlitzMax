' Generated Code Do Not Modify
' package org.allbinary.animation.special
' juses IndexedAnimation SpecialAnimationInterface IndexedAnimationBehavior AnimationBehavior

Type SpecialAnimation Extends IndexedAnimation Implements SpecialAnimationInterface
    

    Method jinit_SpecialAnimation:SpecialAnimation(animationBehavior_l:AnimationBehavior)
        Self.jinit_IndexedAnimation(animationBehavior_l)
        Return Self
    End Method
    

    Method nextFrame()
        Local indexedAnimationBehavior_l:IndexedAnimationBehavior = (IndexedAnimationBehavior(Self.animationBehaviorP))
        indexedAnimationBehavior_l.loopIndex :+ 1
    End Method
    

    Method setLastFrame()
    End Method
    

    Method isComplete:Int()
        Return False
    End Method
    

    Method open()
    End Method
    

    Method close()
    End Method
    

    Method process()
    End Method
End Type

Type SpecialAnimation_S
    Global jinst:SpecialAnimation_S
    Field NULL_SPECIAL_ANIMATION:SpecialAnimation

    Function jc:SpecialAnimation_S()
        If jinst = Null Then
            jinst = New SpecialAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_SPECIAL_ANIMATION = New SpecialAnimation.jinit_SpecialAnimation(New IndexedAnimationBehavior.jinit_IndexedAnimationBehavior(1, 250))
    End Method
    

    Function getInstance:SpecialAnimation()
        Return SpecialAnimation_S.jc().NULL_SPECIAL_ANIMATION
    End Function
End Type

