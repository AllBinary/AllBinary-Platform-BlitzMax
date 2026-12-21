' Generated Code Do Not Modify
' package org.allbinary.animation.compound
' juses IndexedAnimation CompoundAnimationInterface CircularIndexUtil Animation AnimationBehavior PrimitiveIntUtil Exception Graphics GL

Type CompoundIndexedAnimation Extends IndexedAnimation Implements CompoundAnimationInterface
    Field circularIndexUtil_CompoundIndexedAnimation_t:CircularIndexUtil
    Field animationInterfaceArray_CompoundIndexedAnimation:Animation[]
    

    Method jinit_CompoundIndexedAnimation:CompoundIndexedAnimation(animationInterfaceArray:Animation[], animationBehavior_l:AnimationBehavior)
        Self.jinit_IndexedAnimation(animationBehavior_l)
        Self.animationInterfaceArray_CompoundIndexedAnimation = animationInterfaceArray
        Self.circularIndexUtil_CompoundIndexedAnimation_t = CircularIndexUtil_S.createInstance(Self.animationInterfaceArray_CompoundIndexedAnimation.Length)
        Return Self
    End Method
    

    Method setFrame(index:Int)
        Local indexedAnimation_l:IndexedAnimation = IndexedAnimation(Animation(JR.agetO(Self.animationInterfaceArray_CompoundIndexedAnimation, Self.circularIndexUtil_CompoundIndexedAnimation_t.getIndex())))
        indexedAnimation_l.setFrame(index)
    End Method
    

    Method getFrame:Int()
        Local indexedAnimation_l:IndexedAnimation = IndexedAnimation(Animation(JR.agetO(Self.animationInterfaceArray_CompoundIndexedAnimation, Self.circularIndexUtil_CompoundIndexedAnimation_t.getIndex())))
        Return indexedAnimation_l.getFrame()
    End Method
    

    Method getSize:Int()
        Local indexedAnimation_l:IndexedAnimation = IndexedAnimation(Animation(JR.agetO(Self.animationInterfaceArray_CompoundIndexedAnimation, Self.circularIndexUtil_CompoundIndexedAnimation_t.getIndex())))
        Return indexedAnimation_l.getSize()
    End Method
    

    Method previousFrame()
        Local indexedAnimation_l:IndexedAnimation = IndexedAnimation(Animation(JR.agetO(Self.animationInterfaceArray_CompoundIndexedAnimation, Self.circularIndexUtil_CompoundIndexedAnimation_t.getIndex())))
        indexedAnimation_l.previousFrame()
    End Method
    

    Method setSequence(sequence:Int[])
    End Method
    

    Method getSequence:Int[]()
        Return PrimitiveIntUtil_S.getArrayInstance()
    End Method
    

    Method nextFrame()
        Animation(JR.agetO(Self.animationInterfaceArray_CompoundIndexedAnimation, Self.circularIndexUtil_CompoundIndexedAnimation_t.getIndex())).nextFrame()
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Animation(JR.agetO(Self.animationInterfaceArray_CompoundIndexedAnimation, Self.circularIndexUtil_CompoundIndexedAnimation_t.getIndex())).paintXY(graphics_l, x, y)
    End Method
    

    Method paintThreedXYZ(graphics_l:Graphics, x:Int, y:Int, z:Int)
        Animation(JR.agetO(Self.animationInterfaceArray_CompoundIndexedAnimation, Self.circularIndexUtil_CompoundIndexedAnimation_t.getIndex())).paintThreedXYZ(graphics_l, x, y, z)
    End Method
    

    Method getCurrentAnimation:IndexedAnimation()
        Return IndexedAnimation(Animation(JR.agetO(Self.animationInterfaceArray_CompoundIndexedAnimation, Self.circularIndexUtil_CompoundIndexedAnimation_t.getIndex())))
    End Method
    

    Method nextAnimation()
        Local frame:Int = Self.getFrame()
        Self.circularIndexUtil_CompoundIndexedAnimation_t.next_()
        Self.setFrame(frame)
    End Method
    

    Method previousAnimation()
        Local frame:Int = Self.getFrame()
        Self.circularIndexUtil_CompoundIndexedAnimation_t.previous()
        Self.setFrame(frame)
    End Method
    

    Method setAnimation(index:Int)
        Local frame:Int = Self.getFrame()
        Self.circularIndexUtil_CompoundIndexedAnimation_t.setIndex(index)
        Self.setFrame(frame)
    End Method
    

    Method getAnimationInterfaceArray:Animation[]()
        Return Self.animationInterfaceArray_CompoundIndexedAnimation
    End Method
    

    Method setAnimationInterfaceArray(animationInterfaceArray:Animation[])
        Self.animationInterfaceArray_CompoundIndexedAnimation = animationInterfaceArray
    End Method
    

    Method set(gl_l:GL)
        If 1 Then
            Local index:Int = Self.animationInterfaceArray_CompoundIndexedAnimation.Length
            #jl1
            While JR.preAddI(index, -1) >= 0
            Self.animationInterfaceArray_CompoundIndexedAnimation[index].set(gl_l)
            Wend
        End If
    End Method
End Type

Type CompoundIndexedAnimation_S
    Global jinst:CompoundIndexedAnimation_S

    Function jc:CompoundIndexedAnimation_S()
        If jinst = Null Then
            jinst = New CompoundIndexedAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

