' Generated Code Do Not Modify
' package org.allbinary.animation
' juses Animation IndexedAnimationInterface LogUtil CommonStrings AnimationBehavior Exception PrimitiveIntUtil

Type IndexedAnimation Extends Animation Implements IndexedAnimationInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field animationBehaviorP:AnimationBehavior

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_IndexedAnimation()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_IndexedAnimation:IndexedAnimation(animationBehavior_l:AnimationBehavior)
        Self.jinit_Animation()
        Self.jfields_IndexedAnimation()
        Self.animationBehaviorP = animationBehavior_l
        Return Self
    End Method
    

    Method getAnimationBehavior:AnimationBehavior()
        Return Self.animationBehaviorP
    End Method
    

    Method reset()
        Self.animationBehaviorP.reset()
        Self.setFrame(0)
    End Method
    

    Method setFrame(index:Int)
    End Method
    

    Method getFrame:Int()
        Return 0
    End Method
    

    Method getAnimationSize:Int()
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
    

    Method getSize:Int()
        Return 0
    End Method
    

    Method previousFrame()
    End Method
    

    Method isLastFrame:Int()
        If Self.getFrame() = (Self.getSize() - 1) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method setSequence(sequence:Int[])
    End Method
    

    Method getSequence:Int[]()
        Return PrimitiveIntUtil_S.getArrayInstance()
    End Method
    

    Method setState(indexedAnimation_l:IndexedAnimation)
        Self.setFrame(indexedAnimation_l.getFrame())
        Self.setDx(indexedAnimation_l.getDx())
        Self.setDy(indexedAnimation_l.getDy())
    End Method
    

    Method getWidth:Int()
        Return 0
    End Method
    

    Method getHeight:Int()
        Return 0
    End Method
End Type

Type IndexedAnimation_S
    Global jinst:IndexedAnimation_S

    Function jc:IndexedAnimation_S()
        If jinst = Null Then
            jinst = New IndexedAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

