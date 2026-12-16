' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses TouchButton FeaturedAnimationInterfaceFactoryInterfaceFactory TouchButtonInput TouchButtonResource Rectangle CellPosition Exception Animation PointFactory GPoint

Type FullTouchButton Extends TouchButton
    

    Method jinit_FullTouchButton:FullTouchButton(touchButtonInput_l:TouchButtonInput, animationInterface:Animation, hintAnimationInterface:Animation, rawRectangle:Rectangle, cellPosition_l:CellPosition, xBorder:Int, yBorder:Int)
        Self.jinit_TouchButton(touchButtonInput_l, animationInterface, hintAnimationInterface, rawRectangle, cellPosition_l, xBorder, yBorder)
        Return Self
    End Method
    

    Method updateRectangle()
        Try
            Local pointFactory_l:PointFactory = PointFactory_S.getInstance()
            Local x:Int = Self.rawRectangle.getWidth() * Self.cellPositionP.getColumn()
            Local y:Int = Self.rawRectangle.getHeight() * Self.cellPositionP.getRow()
            Self.rectangleP = New Rectangle.jinit_Rectangle(pointFactory_l.createXY(x, y), Self.rawRectangle.getWidth() + (2 * Self.xBorder), Self.rawRectangle.getHeight() + (2 * Self.yBorder))
            Local point:GPoint = GPoint(Self.rectangleP.getPoint())
            Self.animationX = point.getX() + Self.xBorder
            Self.animationY = point.getY() + Self.yBorder
            Self.hintAnimationY = (Self.animationY - Self.rectangleP.getHeight()) Sar 1
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, "updateRectangle", e)
        End Try
    End Method
End Type

Type FullTouchButton_S
    Global jinst:FullTouchButton_S

    Function jc:FullTouchButton_S()
        If jinst = Null Then
            jinst = New FullTouchButton_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createButton:FullTouchButton(touchButtonInput_l:TouchButtonInput, touchButtonResource_l:TouchButtonResource, rawRectangle:Rectangle, cellPosition_l:CellPosition, xBorder:Int, yBorder:Int)
        Return New FullTouchButton.jinit_FullTouchButton(touchButtonInput_l, FeaturedAnimationInterfaceFactoryInterfaceFactory_S.getInstance().get(touchButtonResource_l.RESOURCE).getInstance(0), FeaturedAnimationInterfaceFactoryInterfaceFactory_S.getInstance().get(touchButtonResource_l.HINT).getInstance(0), rawRectangle, cellPosition_l, xBorder, yBorder)
    End Function
End Type

