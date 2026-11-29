' Generated Code Do Not Modify
' package org.allbinary.animation.compound
' juses IndexedAnimation Animation AnimationBehavior PrimitiveIntUtil Exception Graphics

Type SimultaneousCompoundIndexedAnimation Extends IndexedAnimation
    Field animationInterfaceArray_SimultaneousCompoundIndexedAnimation:Animation[]
    

    Method jinit_SimultaneousCompoundIndexedAnimation:SimultaneousCompoundIndexedAnimation(animationInterfaceArray:Animation[], animationBehavior_l:AnimationBehavior)
        Self.jinit_IndexedAnimation(animationBehavior_l)
        Self.animationInterfaceArray_SimultaneousCompoundIndexedAnimation = animationInterfaceArray
        Return Self
    End Method
    

    Method setFrame(frameIndex:Int)
        Local indexedAnimation_l:IndexedAnimation
        If 1 Then
            Local index:Int = Self.animationInterfaceArray_SimultaneousCompoundIndexedAnimation.Length
            #jl1
            While JR.preAddI(index, -1) >= 0
            indexedAnimation_l = IndexedAnimation(Self.animationInterfaceArray_SimultaneousCompoundIndexedAnimation[index])
            indexedAnimation_l.setFrame(frameIndex)
            Wend
        End If
    End Method
    

    Method getFrame:Int()
        Local indexedAnimation_l:IndexedAnimation = IndexedAnimation(Self.animationInterfaceArray_SimultaneousCompoundIndexedAnimation[0])
        Return indexedAnimation_l.getFrame()
    End Method
    

    Method getSize:Int()
        Local indexedAnimation_l:IndexedAnimation = IndexedAnimation(Self.animationInterfaceArray_SimultaneousCompoundIndexedAnimation[0])
        Return indexedAnimation_l.getSize()
    End Method
    

    Method previousFrame()
        Local indexedAnimation_l:IndexedAnimation
        If 1 Then
            Local index:Int = Self.animationInterfaceArray_SimultaneousCompoundIndexedAnimation.Length
            #jl2
            While JR.preAddI(index, -1) >= 0
            indexedAnimation_l = IndexedAnimation(Self.animationInterfaceArray_SimultaneousCompoundIndexedAnimation[index])
            indexedAnimation_l.previousFrame()
            Wend
        End If
    End Method
    

    Method setSequence(sequence:Int[])
    End Method
    

    Method getSequence:Int[]()
        Return PrimitiveIntUtil_S.getArrayInstance()
    End Method
    

    Method nextFrame()
        If 1 Then
            Local index:Int = Self.animationInterfaceArray_SimultaneousCompoundIndexedAnimation.Length
            #jl3
            While JR.preAddI(index, -1) >= 0
            Self.animationInterfaceArray_SimultaneousCompoundIndexedAnimation[index].nextFrame()
            Wend
        End If
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Local size:Int = Self.animationInterfaceArray_SimultaneousCompoundIndexedAnimation.Length
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < size
            Self.animationInterfaceArray_SimultaneousCompoundIndexedAnimation[index].paintXY(graphics_l, x, y)
                index :+ 1
            Wend
        End If
    End Method
    

    Method paintThreedXYZ(graphics_l:Graphics, x:Int, y:Int, z:Int)
        Local size:Int = Self.animationInterfaceArray_SimultaneousCompoundIndexedAnimation.Length
        If 1 Then
            Local index:Int = 0
            #jl5
            While index < size
            Self.animationInterfaceArray_SimultaneousCompoundIndexedAnimation[index].paintThreedXYZ(graphics_l, x, y, z)
                index :+ 1
            Wend
        End If
    End Method
    

    Method getAnimationInterfaceArray:Animation[]()
        Return Self.animationInterfaceArray_SimultaneousCompoundIndexedAnimation
    End Method
    

    Method setAnimationInterfaceArray(animationInterfaceArray:Animation[])
        Self.animationInterfaceArray_SimultaneousCompoundIndexedAnimation = animationInterfaceArray
    End Method
End Type

Type SimultaneousCompoundIndexedAnimation_S
    Global jinst:SimultaneousCompoundIndexedAnimation_S

    Function jc:SimultaneousCompoundIndexedAnimation_S()
        If jinst = Null Then
            jinst = New SimultaneousCompoundIndexedAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

