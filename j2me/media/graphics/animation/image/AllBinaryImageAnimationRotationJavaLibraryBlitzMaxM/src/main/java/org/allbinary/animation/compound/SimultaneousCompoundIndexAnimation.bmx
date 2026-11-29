' Generated Code Do Not Modify
' package org.allbinary.animation.compound
' juses IndexedAnimation AnimationBehavior Exception PrimitiveIntUtil Graphics GL

Type SimultaneousCompoundIndexAnimation Extends IndexedAnimation
    Field animationInterfaceArray_SimultaneousCompoundIndexAnimation:IndexedAnimation[]
    

    Method jinit_SimultaneousCompoundIndexAnimation:SimultaneousCompoundIndexAnimation(animationInterfaceArray:IndexedAnimation[], animationBehavior_l:AnimationBehavior)
        Self.jinit_IndexedAnimation(animationBehavior_l)
        Self.animationInterfaceArray_SimultaneousCompoundIndexAnimation = animationInterfaceArray
        Return Self
    End Method
    

    Method setFrame(frameIndex:Int)
        If 1 Then
            Local index:Int = Self.animationInterfaceArray_SimultaneousCompoundIndexAnimation.Length
            #jl1
            While JR.preAddI(index, -1) >= 0
            Self.animationInterfaceArray_SimultaneousCompoundIndexAnimation[index].setFrame(frameIndex)
            Wend
        End If
    End Method
    

    Method getFrame:Int()
        Return Self.animationInterfaceArray_SimultaneousCompoundIndexAnimation[0].getFrame()
    End Method
    

    Method getAnimationSize:Int()
        Return Self.animationInterfaceArray_SimultaneousCompoundIndexAnimation[0].getAnimationSize()
    End Method
    

    Method getSize:Int()
        Return Self.animationInterfaceArray_SimultaneousCompoundIndexAnimation[0].getSize()
    End Method
    

    Method previousFrame()
        If 1 Then
            Local index:Int = Self.animationInterfaceArray_SimultaneousCompoundIndexAnimation.Length
            #jl2
            While JR.preAddI(index, -1) >= 0
            Self.animationInterfaceArray_SimultaneousCompoundIndexAnimation[index].previousFrame()
            Wend
        End If
    End Method
    

    Method nextFrame()
        If 1 Then
            Local index:Int = Self.animationInterfaceArray_SimultaneousCompoundIndexAnimation.Length
            #jl3
            While JR.preAddI(index, -1) >= 0
            Self.animationInterfaceArray_SimultaneousCompoundIndexAnimation[index].nextFrame()
            Wend
        End If
    End Method
    

    Method setSequence(sequence:Int[])
    End Method
    

    Method getSequence:Int[]()
        Return PrimitiveIntUtil_S.getArrayInstance()
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        If 1 Then
            Local index:Int = Self.animationInterfaceArray_SimultaneousCompoundIndexAnimation.Length
            #jl4
            While JR.preAddI(index, -1) >= 0
            Self.animationInterfaceArray_SimultaneousCompoundIndexAnimation[index].paintXY(graphics_l, x, y)
            Wend
        End If
    End Method
    

    Method paintThreedXYZ(graphics_l:Graphics, x:Int, y:Int, z:Int)
        If 1 Then
            Local index:Int = Self.animationInterfaceArray_SimultaneousCompoundIndexAnimation.Length
            #jl5
            While JR.preAddI(index, -1) >= 0
            Self.animationInterfaceArray_SimultaneousCompoundIndexAnimation[index].paintThreedXYZ(graphics_l, x, y, z)
            Wend
        End If
    End Method
    

    Method set(gl_l:GL)
        If 1 Then
            Local index:Int = Self.animationInterfaceArray_SimultaneousCompoundIndexAnimation.Length
            #jl6
            While JR.preAddI(index, -1) >= 0
            Self.animationInterfaceArray_SimultaneousCompoundIndexAnimation[index].set(gl_l)
            Wend
        End If
    End Method
    

    Method getAnimationInterfaceArray:IndexedAnimation[]()
        Return Self.animationInterfaceArray_SimultaneousCompoundIndexAnimation
    End Method
    

    Method setAnimationInterfaceArray(animationInterfaceArray:IndexedAnimation[])
        Self.animationInterfaceArray_SimultaneousCompoundIndexAnimation = animationInterfaceArray
    End Method
End Type

Type SimultaneousCompoundIndexAnimation_S
    Global jinst:SimultaneousCompoundIndexAnimation_S

    Function jc:SimultaneousCompoundIndexAnimation_S()
        If jinst = Null Then
            jinst = New SimultaneousCompoundIndexAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

