' Generated Code Do Not Modify
' package org.allbinary.animation.compound
' juses RotationAnimation AngleInfo AngleFactory CircularIndexUtil AnimationBehavior Exception PrimitiveIntUtil Graphics Direction Angle GL

Type SimultaneousCompoundRotationAnimation Extends RotationAnimation
    Field animationInterfaceArray_SimultaneousCompoundRotationAnimation:RotationAnimation[]
    

    Method jinit_SimultaneousCompoundRotationAnimation:SimultaneousCompoundRotationAnimation(animationInterfaceArray:RotationAnimation[], animationBehavior_l:AnimationBehavior)
        Self.jinit_RotationAnimation(AngleInfo_S.getInstance(AngleFactory_S.getInstance().QUARTER_TOTAL_ANGLE), CircularIndexUtil_S.createInstance(4), animationBehavior_l)
        Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation = animationInterfaceArray
        Return Self
    End Method
    

    Method setFrame(frameIndex:Int)
        If 1 Then
            Local index:Int = Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation.Length
            #jl1
            While JR.preAddI(index, -1) >= 0
            Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation[index].setFrame(frameIndex)
            Wend
        End If
    End Method
    

    Method getFrame:Int()
        Return Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation[0].getFrame()
    End Method
    

    Method getAnimationSize:Int()
        Return Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation[0].getAnimationSize()
    End Method
    

    Method getSize:Int()
        Return Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation[0].getSize()
    End Method
    

    Method previousFrame()
        If 1 Then
            Local index:Int = Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation.Length
            #jl2
            While JR.preAddI(index, -1) >= 0
            Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation[index].previousFrame()
            Wend
        End If
    End Method
    

    Method nextFrame()
        If 1 Then
            Local index:Int = Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation.Length
            #jl3
            While JR.preAddI(index, -1) >= 0
            Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation[index].nextFrame()
            Wend
        End If
    End Method
    

    Method previousRotation()
        If 1 Then
            Local index:Int = Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation.Length
            #jl4
            While JR.preAddI(index, -1) >= 0
            Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation[index].previousRotation()
            Wend
        End If
    End Method
    

    Method nextRotation()
        If 1 Then
            Local index:Int = Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation.Length
            #jl5
            While JR.preAddI(index, -1) >= 0
            Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation[index].nextRotation()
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
            Local index:Int = Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation.Length
            #jl6
            While JR.preAddI(index, -1) >= 0
            Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation[index].paintXY(graphics_l, x, y)
            Wend
        End If
    End Method
    

    Method paintThreedXYZ(graphics_l:Graphics, x:Int, y:Int, z:Int)
        If 1 Then
            Local index:Int = Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation.Length
            #jl7
            While JR.preAddI(index, -1) >= 0
            Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation[index].paintThreedXYZ(graphics_l, x, y, z)
            Wend
        End If
    End Method
    

    Method setFrameByDirection(direction_l:Direction)
        If 1 Then
            Local index:Int = Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation.Length
            #jl8
            While JR.preAddI(index, -1) >= 0
            Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation[index].setFrameByDirection(direction_l)
            Wend
        End If
    End Method
    

    Method setFrameToAngle(angle_l:Angle)
        If 1 Then
            Local index:Int = Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation.Length
            #jl9
            While JR.preAddI(index, -1) >= 0
            Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation[index].setFrameToAngle(angle_l)
            Wend
        End If
    End Method
    

    Method adjustFrameToAngle(newAngle:Angle)
        Self.adjustFrame(newAngle.getValue())
    End Method
    

    Method adjustFrame(angle_l:Int)
        If 1 Then
            Local index:Int = Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation.Length
            #jl10
            While JR.preAddI(index, -1) >= 0
            Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation[index].adjustFrame(angle_l)
            Wend
        End If
    End Method
    

    Method getAngleInfoP:AngleInfo()
        Return Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation[0].getAngleInfoP()
    End Method
    

    Method getAnimationInterfaceArray:RotationAnimation[]()
        Return Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation
    End Method
    

    Method setAnimationInterfaceArray(animationInterfaceArray:RotationAnimation[])
        Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation = animationInterfaceArray
    End Method
    

    Method set(gl_l:GL)
        If 1 Then
            Local index:Int = Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation.Length
            #jl11
            While JR.preAddI(index, -1) >= 0
            Self.animationInterfaceArray_SimultaneousCompoundRotationAnimation[index].set(gl_l)
            Wend
        End If
    End Method
End Type

Type SimultaneousCompoundRotationAnimation_S
    Global jinst:SimultaneousCompoundRotationAnimation_S

    Function jc:SimultaneousCompoundRotationAnimation_S()
        If jinst = Null Then
            jinst = New SimultaneousCompoundRotationAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

