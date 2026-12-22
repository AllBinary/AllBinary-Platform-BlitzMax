' Generated Code Do Not Modify
' package org.allbinary.game.graphics.hud
' juses UpdateMyFontInterface LogUtil CommonStrings CanvasStrings BasicColorSetUtil DisplayInfoSingleton UpdateMyFontProcessor MyFontProcessor HudGraphicsPosition BasicColorFactory BasicColor Exception Graphics BasicHudFactory Anchor ForcedLogUtil EventStrings AllBinaryEventObject DisplayChangeEvent PointFactory GPoint

Type BasicHud_1 Extends JObject Implements UpdateMyFontInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field canvasStrings_t:CanvasStrings
    Field basicSetColorUtil:BasicColorSetUtil
    Field displayInfo_BasicHud_1:DisplayInfoSingleton
    Field updateMyFontProcessor_BasicHud_1:MyFontProcessor
    Field myFontProcessor_BasicHud_1_t:MyFontProcessor
    Field location_BasicHud_1:Int
    Field direction_BasicHud_1:Int
    Field bufferZone_BasicHud_1:Int
    Field hudGraphicsPosition_BasicHud_1_t:HudGraphicsPosition
    Field x_BasicHud_1:Int
    Field y_BasicHud_1:Int
    Field basicColor_BasicHud_1_t:BasicColor
    Field color_BasicHud_1:Int
    Field updateMaxWidth:Int
    Field updateMaxHeight:Int
    Field offsetY:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicHud_1()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.canvasStrings_t = CanvasStrings_S.getInstance()
        Self.basicSetColorUtil = BasicColorSetUtil_S.getInstance()
        Self.displayInfo_BasicHud_1 = DisplayInfoSingleton_S.getInstance()
        Self.updateMyFontProcessor_BasicHud_1 = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.myFontProcessor_BasicHud_1_t = Self.updateMyFontProcessor_BasicHud_1
        Self.hudGraphicsPosition_BasicHud_1_t = HudGraphicsPosition_S.jc().NULL_HUD_GRAPHICS_POSITION
        Self.basicColor_BasicHud_1_t = BasicColorFactory_S.getInstance().BLACK
    End Method
    

    Method jinit_BasicHud_1:BasicHud_1(location:Int, direction:Int, bufferZone:Int, basicColor_l:BasicColor)
        Self.jfields_BasicHud_1()
        Self.setLocation(location)
        Self.setDirection(direction)
        Self.setBufferZone(bufferZone)
        Self.onDisplayChangeEvent(DisplayInfoSingleton_S.getInstance().displayChangeEvent_t)
        Self.setBasicColorP(basicColor_l)
        Self.color_BasicHud_1 = basicColor_l.intValue()
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Try
            Local jhaN71431:Int = Self.displayInfo_BasicHud_1.getLastWidth(); Self.hudGraphicsPosition_BasicHud_1_t = Self.getHudGraphicsPositionWH(jhaN71431, Self.displayInfo_BasicHud_1.getLastHeight(), Self.updateMaxWidth, Self.updateMaxHeight)
            Self.x_BasicHud_1 = Self.hudGraphicsPosition_BasicHud_1_t.getPoint().getX()
            Self.setY(Self.hudGraphicsPosition_BasicHud_1_t.getPoint().getY())
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, Self.canvasStrings_t.ON_DISPLAY_CHANGE_EVENT, e)
        End Try
        Self.myFontProcessor_BasicHud_1_t = MyFontProcessor_S.getInstance()
    End Method
    

    Method getLocation:Int()
        Return Self.location_BasicHud_1
    End Method
    

    Method getDirection:Int()
        Return Self.direction_BasicHud_1
    End Method
    

    Method getHudGraphicsPositionWH:HudGraphicsPosition(width:Int, height:Int, maxWidth:Int, maxHeight:Int)
        Local x:Int = 0
        Local y:Int = 0
        Local anchor_l:Int = 0
        Local basicHudFactory_l:BasicHudFactory = BasicHudFactory_S.getInstance()
        If basicHudFactory_l.BOTTOMLEFT = Self.getLocation() Then
            x = Self.bufferZone_BasicHud_1 + 2
            y = (height - maxHeight) - Self.bufferZone_BasicHud_1
            anchor_l = Graphics_S.jc().BOTTOM & Graphics_S.jc().LEFT
        ElseIf basicHudFactory_l.BOTTOMRIGHT = Self.getLocation() Then
            x = width - maxWidth
            y = (height - maxHeight) - Self.bufferZone_BasicHud_1
            anchor_l = Graphics_S.jc().BOTTOM & Graphics_S.jc().RIGHT
        ElseIf basicHudFactory_l.TOPLEFT = Self.getLocation() Then
            x = Self.bufferZone_BasicHud_1 + 2
            y = Self.bufferZone_BasicHud_1 + 5
            anchor_l = Anchor_S.jc().TOP_LEFT
        ElseIf basicHudFactory_l.TOPRIGHT = Self.getLocation() Then
            x = width - maxWidth
            y = Self.bufferZone_BasicHud_1 + 5
            anchor_l = Graphics_S.jc().TOP & Graphics_S.jc().RIGHT
        ElseIf basicHudFactory_l.TOPCENTER = Self.getLocation() Then
            x = ((width - maxWidth) / 2)
            y = Self.bufferZone_BasicHud_1 + 5
            anchor_l = Graphics_S.jc().TOP & Graphics_S.jc().HCENTER
        ElseIf basicHudFactory_l.BOTTOMCENTER = Self.getLocation() Then
            x = ((width - maxWidth) / 2)
            y = (height - maxHeight) - Self.bufferZone_BasicHud_1
            anchor_l = Graphics_S.jc().BOTTOM & Graphics_S.jc().HCENTER
        ElseIf basicHudFactory_l.ABSOLUTE = Self.getLocation() Then
            x = maxHeight
            y = maxWidth
            anchor_l = 0
        End If
        Return New HudGraphicsPosition.jinit_HudGraphicsPosition(Self.getPoint(x, y), anchor_l)
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method onDisplayChangeEvent(displayChangeEvent_l:DisplayChangeEvent)
        Self.myFontProcessor_BasicHud_1_t = Self.updateMyFontProcessor_BasicHud_1
    End Method
    

    Method getPoint:GPoint(x:Int, y:Int)
        Return PointFactory_S.getInstance().createXY(x, y)
    End Method
    

    Method getBufferZone:Int()
        Return Self.bufferZone_BasicHud_1
    End Method
    

    Method setBufferZone(bufferZone:Int)
        Self.bufferZone_BasicHud_1 = bufferZone
    End Method
    

    Method setLocation(location:Int)
        Self.location_BasicHud_1 = location
    End Method
    

    Method setDirection(direction:Int)
        Self.direction_BasicHud_1 = direction
    End Method
    

    Method getHudGraphicsPosition:HudGraphicsPosition()
        Return Self.hudGraphicsPosition_BasicHud_1_t
    End Method
    

    Method getColor:Int()
        Return Self.color_BasicHud_1
    End Method
    

    Method getX:Int()
        Return Self.x_BasicHud_1
    End Method
    

    Method setX(x:Int)
        Self.x_BasicHud_1 = x
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Self.basicColor_BasicHud_1_t = basicColor_l
    End Method
    

    Method getBasicColorP:BasicColor()
        Return Self.basicColor_BasicHud_1_t
    End Method
    

    Method setY(y:Int)
        Self.y_BasicHud_1 = y
    End Method
    

    Method getY:Int()
        Return Self.y_BasicHud_1
    End Method
    

    Method paintSSO(graphics_l:Graphics, string__l:String, string2:String, offset:Int)
        Self.myFontProcessor_BasicHud_1_t.process(graphics_l)
        Self.basicSetColorUtil.setBasicColorP(graphics_l, Self.getBasicColorP())
        Local jhaN74609:Int = Self.getY(); graphics_l.drawString(string__l, Self.x_BasicHud_1, jhaN74609, Self.hudGraphicsPosition_BasicHud_1_t.getAnchor())
        Local jhaN74702:Int = Self.getY(); graphics_l.drawString(string2, Self.x_BasicHud_1 + offset, jhaN74702, Self.hudGraphicsPosition_BasicHud_1_t.getAnchor())
    End Method
    

    Method paintSSOO(graphics_l:Graphics, string__l:String, string2:String, offset:Int, offset2:Int)
        Self.myFontProcessor_BasicHud_1_t.process(graphics_l)
        graphics_l.setColor(Self.getColor())
        Local jhaN74983:Int = Self.getY(); graphics_l.drawString(string__l, Self.x_BasicHud_1 + offset, jhaN74983, Self.hudGraphicsPosition_BasicHud_1_t.getAnchor())
        Local jhaN75076:Int = Self.getY(); graphics_l.drawString(string2, Self.x_BasicHud_1 + offset2, jhaN75076, Self.hudGraphicsPosition_BasicHud_1_t.getAnchor())
    End Method
    

    Method paintDXY(graphics_l:Graphics, charArray:Int[], offset:Int, len_:Int, charArray2:Int[], offset2:Int, len2:Int, xOffset:Int, xOffset2:Int)
        Self.myFontProcessor_BasicHud_1_t.process(graphics_l)
        Self.basicSetColorUtil.setBasicColorP(graphics_l, Self.getBasicColorP())
        Local y:Int = Self.getY()
        graphics_l.drawChars(charArray, offset, len_, Self.x_BasicHud_1 + xOffset, y, Self.hudGraphicsPosition_BasicHud_1_t.getAnchor())
        graphics_l.drawChars(charArray2, offset2, len2, Self.x_BasicHud_1 + xOffset2, y, Self.hudGraphicsPosition_BasicHud_1_t.getAnchor())
    End Method
    

    Method paintDX(graphics_l:Graphics, charArray:Int[], offset:Int, len_:Int, charArray2:Int[], offset2:Int, len2:Int, xOffset:Int)
        Self.myFontProcessor_BasicHud_1_t.process(graphics_l)
        Self.basicSetColorUtil.setBasicColorP(graphics_l, Self.getBasicColorP())
        Local y:Int = Self.getY()
        graphics_l.drawChars(charArray, offset, len_, Self.x_BasicHud_1, y, Self.hudGraphicsPosition_BasicHud_1_t.getAnchor())
        graphics_l.drawChars(charArray2, offset2, len2, Self.x_BasicHud_1 + xOffset, y, Self.hudGraphicsPosition_BasicHud_1_t.getAnchor())
    End Method
    

    Method paintOffsetAndLength(graphics_l:Graphics, charArray:Int[], offset:Int, len_:Int)
        Self.myFontProcessor_BasicHud_1_t.process(graphics_l)
        Self.basicSetColorUtil.setBasicColorP(graphics_l, Self.getBasicColorP())
        Local y:Int = Self.getY()
        graphics_l.drawChars(charArray, offset, len_, Self.x_BasicHud_1, y, Self.hudGraphicsPosition_BasicHud_1_t.getAnchor())
    End Method
    

    Method paintString(graphics_l:Graphics, string__l:String)
        Self.myFontProcessor_BasicHud_1_t.process(graphics_l)
        Self.basicSetColorUtil.setBasicColorP(graphics_l, Self.getBasicColorP())
        Local y:Int = Self.getY() + Self.offsetY
        graphics_l.drawString(string__l, Self.x_BasicHud_1, y, Self.hudGraphicsPosition_BasicHud_1_t.getAnchor())
    End Method
End Type

Type BasicHud_1_S
    Global jinst:BasicHud_1_S

    Function jc:BasicHud_1_S()
        If jinst = Null Then
            jinst = New BasicHud_1_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

