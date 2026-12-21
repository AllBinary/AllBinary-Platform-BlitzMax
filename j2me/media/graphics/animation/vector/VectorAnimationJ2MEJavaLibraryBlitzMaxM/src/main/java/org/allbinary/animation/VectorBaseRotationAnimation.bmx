' Generated Code Do Not Modify
' package org.allbinary.animation
' juses RotationAnimation VectorAnimationInterface NullUtil CircularIndexUtil AngleInfo BasicColor AnimationBehavior Exception PrimitiveIntUtil Graphics

Type VectorBaseRotationAnimation Extends RotationAnimation Implements VectorAnimationInterface
    Field currentPoints_VectorBaseRotationAnimation:Int[][][]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_VectorBaseRotationAnimation()
        Self.currentPoints_VectorBaseRotationAnimation = NullUtil_S.getInstance().NULL_INT_ARRAY_ARRAY_ARRAY
    End Method
    

    Method jinit_VectorBaseRotationAnimation:VectorBaseRotationAnimation(angleInfo_l:AngleInfo, currentPoints:Int[][][], basicColor_l:BasicColor, animationBehavior_l:AnimationBehavior)
        Self.jinit_RotationAnimation(angleInfo_l, CircularIndexUtil_S.createInstance(360 / JR.nzI(angleInfo_l.getAngleIncrementInfo().getAngleIncrement())), animationBehavior_l)
        Self.jfields_VectorBaseRotationAnimation()
        Self.setPoints(currentPoints)
        Self.setBasicColorP(basicColor_l)
        Return Self
    End Method
    

    Method getAnimationSize:Int()
        Return Self.getSize()
    End Method
    

    Method getFrame:Int()
        Return Self.circularIndexUtil_t.getIndex()
    End Method
    

    Method setFrame(index:Int)
        Self.circularIndexUtil_t.setIndex(index)
    End Method
    

    Method nextFrame()
        Self.circularIndexUtil_t.next_()
    End Method
    

    Method previousFrame()
        Self.circularIndexUtil_t.previous()
    End Method
    

    Method getSize:Int()
        Return Self.currentPoints_VectorBaseRotationAnimation.Length
    End Method
    

    Method setSequence(sequence:Int[])
    End Method
    

    Method getSequence:Int[]()
        Return PrimitiveIntUtil_S.getArrayInstance()
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Self.basicSetColorUtil.setBasicColorP(graphics_l, Self.basicColor_t)
        Try
            Local nextPointX:Int = 0
            Local nextPointY:Int = 0
            Local nextPoint:Int[]
            Local point:Int[]
            Local currentPointsFrame:Int[][] = Int[][](JR.agetO(Self.currentPoints_VectorBaseRotationAnimation, Self.circularIndexUtil_t.getIndex()))
            Local size:Int = currentPointsFrame.Length
            Local index:Int = size - 2
            #jl1
            While JR.preAddI(index, -1) >= 0
                nextPoint = currentPointsFrame[index]
                point = currentPointsFrame[index + 1]
                nextPointX = nextPoint[0]
                nextPointY = nextPoint[1]
                If nextPointX <> 1000 Then
                    graphics_l.drawLine(point[0] + x, point[1] + y, nextPointX + x, nextPointY + y)
                Else
                    index :- 1
                End If
            Wend
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, "paintVectors", e)
        End Try
    End Method
    

    Method getPoints:Int[][](frame:Int)
        Return Self.currentPoints_VectorBaseRotationAnimation[frame]
    End Method
    

    Method setPoints(currentPoints:Int[][][])
        Self.currentPoints_VectorBaseRotationAnimation = currentPoints
        Self.circularIndexUtil_t = CircularIndexUtil_S.createInstance(Self.currentPoints_VectorBaseRotationAnimation.Length)
    End Method
    

    Method getBasicColorP:BasicColor()
        Return Super.getBasicColorP()
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Super.setBasicColorP(basicColor_l)
    End Method
End Type

Type VectorBaseRotationAnimation_S
    Global jinst:VectorBaseRotationAnimation_S

    Function jc:VectorBaseRotationAnimation_S()
        If jinst = Null Then
            jinst = New VectorBaseRotationAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

