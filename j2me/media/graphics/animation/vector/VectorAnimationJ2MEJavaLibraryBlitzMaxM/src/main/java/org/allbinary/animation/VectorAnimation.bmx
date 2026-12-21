' Generated Code Do Not Modify
' package org.allbinary.animation
' juses IndexedAnimation VectorAnimationInterface BasicColor AnimationBehavior NullUtil CircularIndexUtil Exception PrimitiveIntUtil Graphics

Type VectorAnimation Extends IndexedAnimation Implements VectorAnimationInterface
    Field currentPoints_VectorAnimation:Int[][][]
    Field circularIndexUtil_VectorAnimation_t:CircularIndexUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_VectorAnimation()
        Self.currentPoints_VectorAnimation = NullUtil_S.getInstance().NULL_INT_ARRAY_ARRAY_ARRAY
        Self.circularIndexUtil_VectorAnimation_t = CircularIndexUtil_S.createInstance(0)
    End Method
    

    Method jinit_VectorAnimation:VectorAnimation(currentPoints:Int[][][], basicColor_l:BasicColor, animationBehavior_l:AnimationBehavior)
        Self.jinit_IndexedAnimation(animationBehavior_l)
        Self.jfields_VectorAnimation()
        Self.setPoints(currentPoints)
        Self.setBasicColorP(basicColor_l)
        Return Self
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Local changed:Int = False
        If (Self.getBasicColorP() = Null) Or (Self.getBasicColorP().intValue() <> basicColor_l.intValue()) Then
            changed = True
        End If
        Super.setBasicColorP(basicColor_l)
        If changed Then
            Self.updateModifiers()
        End If
    End Method
    

    Method changeBasicColor(basicColor_l:BasicColor)
        Local changed:Int = False
        If (Self.getChangeBasicColor() = Null) Or (Self.getChangeBasicColor().intValue() <> basicColor_l.intValue()) Then
            changed = True
        End If
        Super.changeBasicColor(basicColor_l)
        If changed Then
            Self.updateModifiers()
        End If
    End Method
    

    Method setAlpha(alpha:Int)
        Local changed:Int = False
        If Self.alphaP <> alpha Then
            changed = True
        End If
        Super.setAlpha(alpha)
        If changed Then
            Self.updateModifiers()
        End If
    End Method
    

    Method setScale(scaleX:Float, scaleY:Float)
    End Method
    

    Method setMaxScale(maxScaleX:Float, maxScaleY:Float)
    End Method
    

    Method updateModifiers()
    End Method
    

    Method getAnimationSize:Int()
        Return Self.getSize()
    End Method
    

    Method getSize:Int()
        Return Self.currentPoints_VectorAnimation.Length
    End Method
    

    Method setSequence(sequence:Int[])
    End Method
    

    Method getSequence:Int[]()
        Return PrimitiveIntUtil_S.getArrayInstance()
    End Method
    

    Method nextFrame()
        Self.circularIndexUtil_VectorAnimation_t.next_()
    End Method
    

    Method previousFrame()
        Self.circularIndexUtil_VectorAnimation_t.previous()
    End Method
    

    Method paintVectors(graphics_l:Graphics, x:Int, y:Int)
        Try
            Local nextPointX:Int = 0
            Local nextPointY:Int = 0
            Local nextPoint:Int[]
            Local point:Int[]
            Local currentPointsFrame:Int[][] = Int[][](JR.agetO(Self.currentPoints_VectorAnimation, Self.circularIndexUtil_VectorAnimation_t.getIndex()))
            Local size:Int = currentPointsFrame.Length
            Local index:Int = size - 2
            #jl2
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
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Self.basicSetColorUtil.setBasicColorP(graphics_l, Self.basicColor_t)
        Self.paintVectors(graphics_l, x, y)
    End Method
    

    Method getFrame:Int()
        Return Self.circularIndexUtil_VectorAnimation_t.getIndex()
    End Method
    

    Method setFrame(index:Int)
        Self.circularIndexUtil_VectorAnimation_t.setIndex(index)
    End Method
    

    Method getPoints:Int[][](frame:Int)
        Return Self.currentPoints_VectorAnimation[frame]
    End Method
    

    Method setPoints(currentPoints:Int[][][])
        Self.currentPoints_VectorAnimation = currentPoints
        Self.circularIndexUtil_VectorAnimation_t = CircularIndexUtil_S.createInstance(currentPoints.Length)
    End Method
    

    Method getBasicColorP:BasicColor()
        Return Super.getBasicColorP()
    End Method
End Type

Type VectorAnimation_S
    Global jinst:VectorAnimation_S

    Function jc:VectorAnimation_S()
        If jinst = Null Then
            jinst = New VectorAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createVectorAnimation:VectorAnimation(currentPoints2:Int[][], basicColor_l:BasicColor, animationBehavior_l:AnimationBehavior)
        Local currentPoints:Int[][][] = JR.jnewArray3_Int(1, currentPoints2.Length, 2)
        Local size:Int = currentPoints2.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            currentPoints[0][index][0] = currentPoints2[index][0]
            currentPoints[0][index][1] = currentPoints2[index][1]
                index :+ 1
            Wend
        End If
        Return New VectorAnimation.jinit_VectorAnimation(currentPoints, basicColor_l, animationBehavior_l)
    End Function
End Type

