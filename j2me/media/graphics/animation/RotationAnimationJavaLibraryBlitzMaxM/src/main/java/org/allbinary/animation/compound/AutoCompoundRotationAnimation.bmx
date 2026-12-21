' Generated Code Do Not Modify
' package org.allbinary.animation.compound
' juses RotationAnimation CompoundAnimationInterface AngleInfo AngleFactory CircularIndexUtil AnimationBehavior Exception PrimitiveIntUtil Graphics IndexedAnimation Direction Angle GL

Type AutoCompoundRotationAnimation Extends RotationAnimation Implements CompoundAnimationInterface
    Field animationInterfaceArray_AutoCompoundRotationAnimation:RotationAnimation[]
    

    Method jinit_AutoCompoundRotationAnimation:AutoCompoundRotationAnimation(animationInterfaceArray:RotationAnimation[], animationBehavior_l:AnimationBehavior)
        Self.jinit_RotationAnimation(AngleInfo_S.getInstance(AngleFactory_S.getInstance().QUARTER_TOTAL_ANGLE), CircularIndexUtil_S.createInstance(4), animationBehavior_l)
        Self.animationInterfaceArray_AutoCompoundRotationAnimation = animationInterfaceArray
        Self.circularIndexUtil_t = CircularIndexUtil_S.createInstance(Self.animationInterfaceArray_AutoCompoundRotationAnimation.Length)
        Return Self
    End Method
    

    Method setFrame(index:Int)
        RotationAnimation(JR.agetO(Self.animationInterfaceArray_AutoCompoundRotationAnimation, Self.circularIndexUtil_t.getIndex())).setFrame(index)
    End Method
    

    Method getFrame:Int()
        Return RotationAnimation(JR.agetO(Self.animationInterfaceArray_AutoCompoundRotationAnimation, Self.circularIndexUtil_t.getIndex())).getFrame()
    End Method
    

    Method getAnimationSize:Int()
        Return RotationAnimation(JR.agetO(Self.animationInterfaceArray_AutoCompoundRotationAnimation, Self.circularIndexUtil_t.getIndex())).getAnimationSize()
    End Method
    

    Method getSize:Int()
        Return RotationAnimation(JR.agetO(Self.animationInterfaceArray_AutoCompoundRotationAnimation, Self.circularIndexUtil_t.getIndex())).getSize()
    End Method
    

    Method previousFrame()
        Self.circularIndexUtil_t.previous()
        RotationAnimation(JR.agetO(Self.animationInterfaceArray_AutoCompoundRotationAnimation, Self.circularIndexUtil_t.getIndex())).previousFrame()
    End Method
    

    Method nextFrame()
        Self.circularIndexUtil_t.next_()
        RotationAnimation(JR.agetO(Self.animationInterfaceArray_AutoCompoundRotationAnimation, Self.circularIndexUtil_t.getIndex())).nextFrame()
    End Method
    

    Method previousRotation()
        RotationAnimation(JR.agetO(Self.animationInterfaceArray_AutoCompoundRotationAnimation, Self.circularIndexUtil_t.getIndex())).previousRotation()
    End Method
    

    Method nextRotation()
        RotationAnimation(JR.agetO(Self.animationInterfaceArray_AutoCompoundRotationAnimation, Self.circularIndexUtil_t.getIndex())).nextRotation()
    End Method
    

    Method setSequence(sequence:Int[])
    End Method
    

    Method getSequence:Int[]()
        Return PrimitiveIntUtil_S.getArrayInstance()
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        RotationAnimation(JR.agetO(Self.animationInterfaceArray_AutoCompoundRotationAnimation, Self.circularIndexUtil_t.getIndex())).paintXY(graphics_l, x, y)
    End Method
    

    Method paintThreedXYZ(graphics_l:Graphics, x:Int, y:Int, z:Int)
        RotationAnimation(JR.agetO(Self.animationInterfaceArray_AutoCompoundRotationAnimation, Self.circularIndexUtil_t.getIndex())).paintThreedXYZ(graphics_l, x, y, z)
    End Method
    

    Method getCurrentAnimation:IndexedAnimation()
        Return RotationAnimation(JR.agetO(Self.animationInterfaceArray_AutoCompoundRotationAnimation, Self.circularIndexUtil_t.getIndex()))
    End Method
    

    Method nextAnimation()
        Local frame:Int = Self.getFrame()
        Self.circularIndexUtil_t.next_()
        Self.setFrame(frame)
    End Method
    

    Method previousAnimation()
        Local frame:Int = Self.getFrame()
        Self.circularIndexUtil_t.previous()
        Self.setFrame(frame)
    End Method
    

    Method setAnimation(index:Int)
        Local frame:Int = Self.getFrame()
        Self.circularIndexUtil_t.setIndex(index)
        Self.setFrame(frame)
    End Method
    

    Method setFrameByDirection(direction_l:Direction)
        RotationAnimation(JR.agetO(Self.animationInterfaceArray_AutoCompoundRotationAnimation, Self.circularIndexUtil_t.getIndex())).setFrameByDirection(direction_l)
    End Method
    

    Method setFrameToAngle(angle_l:Angle)
        RotationAnimation(JR.agetO(Self.animationInterfaceArray_AutoCompoundRotationAnimation, Self.circularIndexUtil_t.getIndex())).setFrameToAngle(angle_l)
    End Method
    

    Method adjustFrameToAngle(newAngle:Angle)
        Self.adjustFrame(newAngle.getValue())
    End Method
    

    Method adjustFrame(angle_l:Int)
        RotationAnimation(JR.agetO(Self.animationInterfaceArray_AutoCompoundRotationAnimation, Self.circularIndexUtil_t.getIndex())).adjustFrame(angle_l)
    End Method
    

    Method getAngleInfoP:AngleInfo()
        Return RotationAnimation(JR.agetO(Self.animationInterfaceArray_AutoCompoundRotationAnimation, Self.circularIndexUtil_t.getIndex())).getAngleInfoP()
    End Method
    

    Method getAnimationInterfaceArray:RotationAnimation[]()
        Return Self.animationInterfaceArray_AutoCompoundRotationAnimation
    End Method
    

    Method setAnimationInterfaceArray(animationInterfaceArray:RotationAnimation[])
        Self.animationInterfaceArray_AutoCompoundRotationAnimation = animationInterfaceArray
    End Method
    

    Method set(gl_l:GL)
        If 1 Then
            Local index:Int = Self.animationInterfaceArray_AutoCompoundRotationAnimation.Length
            #jl1
            While JR.preAddI(index, -1) >= 0
            Self.animationInterfaceArray_AutoCompoundRotationAnimation[index].set(gl_l)
            Wend
        End If
    End Method
End Type

Type AutoCompoundRotationAnimation_S
    Global jinst:AutoCompoundRotationAnimation_S

    Function jc:AutoCompoundRotationAnimation_S()
        If jinst = Null Then
            jinst = New AutoCompoundRotationAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

