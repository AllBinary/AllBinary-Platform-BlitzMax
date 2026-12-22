' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses Paintable FeaturedAnimationInterfaceFactoryInterfaceFactory TouchButtonInput TouchButtonResource Rectangle CellPosition Exception LogUtil CommonStrings Animation RectangleFactory StringMaker Graphics PointFactory GPoint StringUtil

Type TouchButton Extends Paintable
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field touchButtonInput_TouchButton_t:TouchButtonInput
    Field animationInterface_TouchButton:Animation
    Field hintAnimationInterface_TouchButton:Animation
    Field rawRectangle:Rectangle
    Field xBorder:Int
    Field yBorder:Int
    Field rectangleP:Rectangle
    Field cellPositionP:CellPosition
    Field animationX:Int
    Field animationY:Int
    Field hintAnimationY:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TouchButton()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.rectangleP = RectangleFactory_S.jc().SINGLETON
    End Method
    

    Method jinit_TouchButton:TouchButton(touchButtonInput_l:TouchButtonInput, animationInterface:Animation, hintAnimationInterface:Animation, rawRectangle:Rectangle, cellPosition_l:CellPosition, xBorder:Int, yBorder:Int)
        Self.jinit_Paintable()
        Self.jfields_TouchButton()
        Self.touchButtonInput_TouchButton_t = touchButtonInput_l
        Self.animationInterface_TouchButton = animationInterface
        Self.hintAnimationInterface_TouchButton = hintAnimationInterface
        Self.rawRectangle = rawRectangle
        Self.cellPositionP = cellPosition_l
        Self.xBorder = xBorder
        Self.yBorder = yBorder
        Self.updateRectangle()
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Created: ").append(Self.toString()).toString(), Self, Self.commonStrings_t.CONSTRUCTOR_t)
        Return Self
    End Method
    

    Method paintHint(graphics_l:Graphics)
        Self.hintAnimationInterface_TouchButton.paintXY(graphics_l, Self.animationX, Self.hintAnimationY)
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.animationInterface_TouchButton.paintXY(graphics_l, Self.animationX, Self.animationY)
    End Method
    

    Method updateRectangle()
        Try
            Local pointFactory_l:PointFactory = PointFactory_S.getInstance()
            Local x:Int = Self.rawRectangle.getWidth() * Self.cellPositionP.getColumn()
            Local y:Int = Self.rawRectangle.getHeight() * Self.cellPositionP.getRow()
            Local jhaN71772:GPoint = pointFactory_l.createXY(x + Self.xBorder, y + Self.yBorder); Local jhaN71839:Int = Self.rawRectangle.getWidth(); Self.rectangleP = New Rectangle.jinit_Rectangle(jhaN71772, jhaN71839, Self.rawRectangle.getHeight())
            Local point:GPoint = Self.rectangleP.getPoint()
            Self.animationX = point.getX()
            Self.animationY = point.getY()
            Self.hintAnimationY = Self.animationY - 32
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, "updateRectangle", e)
        End Try
    End Method
    

    Method getCellPosition:CellPosition()
        Return Self.cellPositionP
    End Method
    

    Method getRectangle:Rectangle()
        Return Self.rectangleP
    End Method
    

    Method getTouchButtonInput:TouchButtonInput()
        Return Self.touchButtonInput_TouchButton_t
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        stringBuffer.append("TouchButton: ")
        stringBuffer.append(stringUtil_l.toString(Self.getRectangle()))
        stringBuffer.append(" CellPosition: ")
        stringBuffer.append(stringUtil_l.toString(Self.cellPositionP))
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
    

    Function createButton:TouchButton(touchButtonInput_l:TouchButtonInput, touchButtonResource_l:TouchButtonResource, rawRectangle:Rectangle, cellPosition_l:CellPosition, xBorder:Int, yBorder:Int)
        Return New TouchButton.jinit_TouchButton(touchButtonInput_l, FeaturedAnimationInterfaceFactoryInterfaceFactory_S.getInstance().get(touchButtonResource_l.RESOURCE).getInstance(0), FeaturedAnimationInterfaceFactoryInterfaceFactory_S.getInstance().get(touchButtonResource_l.HINT).getInstance(0), rawRectangle, cellPosition_l, xBorder, yBorder)
    End Function
End Type

