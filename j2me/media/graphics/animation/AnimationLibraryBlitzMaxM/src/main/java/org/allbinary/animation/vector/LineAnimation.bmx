' Generated Code Do Not Modify
' package org.allbinary.animation.vector
' juses Animation ColorCompositeInterface PositionInterface NullUtil BasicColor Graphics

Type LineAnimation Extends Animation Implements ColorCompositeInterface, PositionInterface
    Field newLine_LineAnimation:Int[][]
    Field tempLine_LineAnimation:Int[][]
    Field line_LineAnimation:Int[][]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LineAnimation()
        Self.newLine_LineAnimation = JR.jnewArray2_Int(2, 2)
        Self.tempLine_LineAnimation = NullUtil_S.getInstance().NULL_INT_ARRAY_ARRAY
        Self.line_LineAnimation = JR.jnewArray2_Int(2, 2)
    End Method
    

    Method jinit_LineAnimation:LineAnimation(basicColor_l:BasicColor)
        Self.jinit_Animation()
        Self.jfields_LineAnimation()
        Self.setBasicColorP(basicColor_l)
        Return Self
    End Method
    

    Method init(x:Int, y:Int)
        Self.newLine_LineAnimation[0][0] = x
        Self.newLine_LineAnimation[0][1] = y
        Self.newLine_LineAnimation[1][0] = x
        Self.newLine_LineAnimation[1][1] = y
        Self.tempLine_LineAnimation = Self.line_LineAnimation
        Self.line_LineAnimation = Self.newLine_LineAnimation
        Self.newLine_LineAnimation = Self.tempLine_LineAnimation
    End Method
    

    Method setPosition(x:Int, y:Int, z:Int)
        Self.newLine_LineAnimation[0][0] = Self.line_LineAnimation[1][0]
        Self.newLine_LineAnimation[0][1] = Self.line_LineAnimation[1][1]
        Self.newLine_LineAnimation[1][0] = x
        Self.newLine_LineAnimation[1][1] = y
        Self.tempLine_LineAnimation = Self.line_LineAnimation
        Self.line_LineAnimation = Self.newLine_LineAnimation
        Self.newLine_LineAnimation = Self.tempLine_LineAnimation
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Local currentLine:Int[][] = Self.line_LineAnimation
        Local jhaN68608:BasicColor = Self.getBasicColorP(); Self.basicSetColorUtil.setBasicColorP3(graphics_l, jhaN68608, Self.getColor())
        graphics_l.drawLine(currentLine[0][0], currentLine[0][1], currentLine[1][0], currentLine[1][1])
    End Method
    

    Method nextFrame()
    End Method
    

    Method getBasicColorP:BasicColor()
        Return Super.getBasicColorP()
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Super.setBasicColorP(basicColor_l)
    End Method
End Type

Type LineAnimation_S
    Global jinst:LineAnimation_S

    Function jc:LineAnimation_S()
        If jinst = Null Then
            jinst = New LineAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

