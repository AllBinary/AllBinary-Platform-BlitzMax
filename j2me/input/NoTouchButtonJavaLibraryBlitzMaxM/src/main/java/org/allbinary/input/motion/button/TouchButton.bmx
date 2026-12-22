' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses Paintable LogUtil CommonStrings TouchButtonInput Animation Rectangle RectangleFactory CellPosition StringMaker AnimationInterface Graphics PointFactory GPoint Exception StringUtil

Type TouchButton Extends Paintable
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field touchButtonInput_TouchButton_t:TouchButtonInput
    Field animationInterface_TouchButton:Animation
    Field rawRectangle:Rectangle
    Field xBorder:Int
    Field yBorder:Int
    Field rectangle_t:Rectangle
    Field cellPosition_t:CellPosition
    Field animationX:Int
    Field animationY:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TouchButton()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.rectangle_t = RectangleFactory_S.jc().SINGLETON
    End Method
    

    Method jinit_TouchButton:TouchButton(touchButtonInput_l:TouchButtonInput, animationInterface_l:AnimationInterface, rawRectangle:Rectangle, cellPosition_l:CellPosition, xBorder:Int, yBorder:Int)
        Self.jinit_Paintable()
        Self.jfields_TouchButton()
        Self.touchButtonInput_TouchButton_t = touchButtonInput_l
        Self.animationInterface_TouchButton = Animation(animationInterface_l)
        Self.rawRectangle = rawRectangle
        Self.cellPosition_t = cellPosition_l
        Self.xBorder = xBorder
        Self.yBorder = yBorder
        Self.updateRectangle()
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Created: ").append(Self.toString()).toString(), Self, Self.commonStrings_t.CONSTRUCTOR_t)
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.animationInterface_TouchButton.paintXY(graphics_l, Self.animationX, Self.animationY)
    End Method
    

    Method updateRectangle()
        Try
            Local x:Int = Self.rawRectangle.getWidth() * Self.cellPosition_t.getColumn()
            Local y:Int = Self.rawRectangle.getHeight() * Self.cellPosition_t.getRow()
            Local pointFactory_l:PointFactory = PointFactory_S.getInstance()
            Local jhaN70946:GPoint = pointFactory_l.createXY(x + Self.xBorder, y + Self.yBorder); Local jhaN71013:Int = Self.rawRectangle.getWidth(); Self.rectangle_t = New Rectangle.jinit_Rectangle(jhaN70946, jhaN71013, Self.rawRectangle.getHeight())
            Local point:GPoint = Self.rectangle_t.getPoint()
            Self.animationX = point.getX()
            Self.animationY = point.getY()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, "updateRectangle", e)
        End Try
    End Method
    

    Method getCellPositionP:CellPosition()
        Return Self.cellPosition_t
    End Method
    

    Method getRectangleP:Rectangle()
        Return Self.rectangle_t
    End Method
    

    Method getTouchButtonInput:TouchButtonInput()
        Return Self.touchButtonInput_TouchButton_t
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        stringBuffer.append("TouchButton: ")
        stringBuffer.append(stringUtil_l.toString(Self.rectangle_t))
        stringBuffer.append(" CellPosition: ")
        stringBuffer.append(stringUtil_l.toString(Self.cellPosition_t))
        stringBuffer.append(" xBorder: ")
        stringBuffer.appendint(Self.xBorder)
        stringBuffer.append(" yBorder: ")
        stringBuffer.appendint(Self.yBorder)
        Return stringBuffer.toString()
    End Method
End Type

Type TouchButton_S
    Global jinst:TouchButton_S

    Function jc:TouchButton_S()
        If jinst = Null Then
            jinst = New TouchButton_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

