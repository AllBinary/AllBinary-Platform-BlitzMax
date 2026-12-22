' Generated Code Do Not Modify
' package org.allbinary.game.graphics.hud
' juses UpdateMyFontInterface LogUtil CommonStrings CanvasStrings BasicColorSetUtil DisplayInfoSingleton UpdateMyFontProcessor MyFontProcessor HudGraphicsPosition BasicColorFactory BasicColor Exception Graphics BasicHudFactory Anchor ForcedLogUtil EventStrings AllBinaryEventObject DisplayChangeEvent PointFactory GPoint J2MEUtil

Type BasicHud Extends JObject Implements UpdateMyFontInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field canvasStrings_t:CanvasStrings
    Field basicSetColorUtil:BasicColorSetUtil
    Field displayInfo_BasicHud:DisplayInfoSingleton
    Field updateMyFontProcessor:MyFontProcessor
    Field myFontProcessor_t:MyFontProcessor
    Field location_BasicHud:Int
    Field direction_BasicHud:Int
    Field bufferZone_BasicHud:Int
    Field bufferZoneY_BasicHud:Int
    Field hudGraphicsPosition_BasicHud_t:HudGraphicsPosition
    Field x_BasicHud:Int
    Field y_BasicHud:Int
    Field basicColor_BasicHud_t:BasicColor
    Field color_BasicHud:Int
    Field updateMaxWidth:Int
    Field updateMaxHeight:Int
    Field offsetY:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicHud()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.canvasStrings_t = CanvasStrings_S.getInstance()
        Self.basicSetColorUtil = BasicColorSetUtil_S.getInstance()
        Self.displayInfo_BasicHud = DisplayInfoSingleton_S.getInstance()
        Self.updateMyFontProcessor = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.myFontProcessor_t = Self.updateMyFontProcessor
        Self.hudGraphicsPosition_BasicHud_t = HudGraphicsPosition_S.jc().NULL_HUD_GRAPHICS_POSITION
        Self.basicColor_BasicHud_t = BasicColorFactory_S.getInstance().BLACK
    End Method
    

    Method jinit_BasicHud:BasicHud(location:Int, direction:Int, bufferZone:Int, basicColor_l:BasicColor)
        Self.jfields_BasicHud()
        Self.setLocation(location)
        Self.setDirection(direction)
        Self.setBufferZone(bufferZone)
        Self.onDisplayChangeEvent(DisplayInfoSingleton_S.getInstance().displayChangeEvent_t)
        Self.setBasicColorP(basicColor_l)
        Self.color_BasicHud = basicColor_l.intValue()
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Try
            Local jhaN71507:Int = Self.displayInfo_BasicHud.getLastWidth(); Self.hudGraphicsPosition_BasicHud_t = Self.getHudGraphicsPositionWH(jhaN71507, Self.displayInfo_BasicHud.getLastHeight(), Self.updateMaxWidth, Self.updateMaxHeight)
            Self.x_BasicHud = Self.hudGraphicsPosition_BasicHud_t.getPoint().getX()
            Self.setY(Self.hudGraphicsPosition_BasicHud_t.getPoint().getY())
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, Self.canvasStrings_t.ON_DISPLAY_CHANGE_EVENT, e)
        End Try
        Self.myFontProcessor_t = MyFontProcessor_S.getInstance()
    End Method
    

    Method getLocation:Int()
        Return Self.location_BasicHud
    End Method
    

    Method getDirection:Int()
        Return Self.direction_BasicHud
    End Method
    

    Method getHudGraphicsPositionWH:HudGraphicsPosition(width:Int, height:Int, maxWidth:Int, maxHeight:Int)
        Local x:Int = 0
        Local y:Int = 0
        Local anchor_l:Int = 0
        Local basicHudFactory_l:BasicHudFactory = BasicHudFactory_S.getInstance()
        If basicHudFactory_l.BOTTOMLEFT = Self.getLocation() Then
            x = Self.bufferZone_BasicHud + 2
            y = (height - maxHeight) - Self.bufferZone_BasicHud
            anchor_l = Graphics_S.jc().BOTTOM & Graphics_S.jc().LEFT
        ElseIf basicHudFactory_l.BOTTOMRIGHT = Self.getLocation() Then
            x = width - maxWidth
            y = (height - maxHeight) - Self.bufferZone_BasicHud
            anchor_l = Graphics_S.jc().BOTTOM & Graphics_S.jc().RIGHT
        ElseIf basicHudFactory_l.TOPLEFT = Self.getLocation() Then
            x = Self.bufferZone_BasicHud + 2
            y = Self.bufferZoneY_BasicHud
            anchor_l = Anchor_S.jc().TOP_LEFT
        ElseIf basicHudFactory_l.TOPRIGHT = Self.getLocation() Then
            x = width - maxWidth
            y = Self.bufferZoneY_BasicHud
            anchor_l = Graphics_S.jc().TOP & Graphics_S.jc().RIGHT
        ElseIf basicHudFactory_l.TOPCENTER = Self.getLocation() Then
            x = ((width - maxWidth) / 2)
            y = Self.bufferZoneY_BasicHud
            anchor_l = Graphics_S.jc().TOP & Graphics_S.jc().HCENTER
        ElseIf basicHudFactory_l.BOTTOMCENTER = Self.getLocation() Then
            x = ((width - maxWidth) / 2)
            y = (height - maxHeight) - Self.bufferZone_BasicHud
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
        Self.myFontProcessor_t = Self.updateMyFontProcessor
    End Method
    

    Method getPoint:GPoint(x:Int, y:Int)
        Return PointFactory_S.getInstance().createXY(x, y)
    End Method
    

    Method getBufferZone:Int()
        Return Self.bufferZone_BasicHud
    End Method
    

    Method setBufferZone(bufferZone:Int)
        Self.bufferZone_BasicHud = bufferZone
        If J2MEUtil_S.isHTML() Then
            Self.bufferZoneY_BasicHud = Self.bufferZone_BasicHud
        Else
            Self.bufferZoneY_BasicHud = Self.bufferZone_BasicHud + 5
        End If
    End Method
    

    Method setLocation(location:Int)
        Self.location_BasicHud = location
    End Method
    

    Method setDirection(direction:Int)
        Self.direction_BasicHud = direction
    End Method
    

    Method getHudGraphicsPosition:HudGraphicsPosition()
        Return Self.hudGraphicsPosition_BasicHud_t
    End Method
    

    Method getColor:Int()
        Return Self.color_BasicHud
    End Method
    

    Method getX:Int()
        Return Self.x_BasicHud
    End Method
    

    Method setX(x:Int)
        Self.x_BasicHud = x
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Self.basicColor_BasicHud_t = basicColor_l
    End Method
    

    Method getBasicColorP:BasicColor()
        Return Self.basicColor_BasicHud_t
    End Method
    

    Method setY(y:Int)
        Self.y_BasicHud = y
    End Method
    

    Method getY:Int()
        Return Self.y_BasicHud
    End Method
    

    Method paintSSO(graphics_l:Graphics, string__l:String, string2:String, offset:Int)
        Self.myFontProcessor_t.process(graphics_l)
        Self.basicSetColorUtil.setBasicColorP(graphics_l, Self.getBasicColorP())
        Local jhaN74763:Int = Self.getY(); graphics_l.drawString(string__l, Self.x_BasicHud, jhaN74763, Self.hudGraphicsPosition_BasicHud_t.getAnchor())
        Local jhaN74856:Int = Self.getY(); graphics_l.drawString(string2, Self.x_BasicHud + offset, jhaN74856, Self.hudGraphicsPosition_BasicHud_t.getAnchor())
    End Method
    

    Method paintSSOO(graphics_l:Graphics, string__l:String, string2:String, offset:Int, offset2:Int)
        Self.myFontProcessor_t.process(graphics_l)
        graphics_l.setColor(Self.getColor())
        Local jhaN75137:Int = Self.getY(); graphics_l.drawString(string__l, Self.x_BasicHud + offset, jhaN75137, Self.hudGraphicsPosition_BasicHud_t.getAnchor())
        Local jhaN75230:Int = Self.getY(); graphics_l.drawString(string2, Self.x_BasicHud + offset2, jhaN75230, Self.hudGraphicsPosition_BasicHud_t.getAnchor())
    End Method
    

    Method paintDXY(graphics_l:Graphics, charArray:Int[], offset:Int, len_:Int, charArray2:Int[], offset2:Int, len2:Int, xOffset:Int, xOffset2:Int)
        Self.myFontProcessor_t.process(graphics_l)
        Self.basicSetColorUtil.setBasicColorP(graphics_l, Self.getBasicColorP())
        Local y:Int = Self.getY()
        graphics_l.drawChars(charArray, offset, len_, Self.x_BasicHud + xOffset, y, Self.hudGraphicsPosition_BasicHud_t.getAnchor())
        graphics_l.drawChars(charArray2, offset2, len2, Self.x_BasicHud + xOffset2, y, Self.hudGraphicsPosition_BasicHud_t.getAnchor())
    End Method
    

    Method paintDX(graphics_l:Graphics, charArray:Int[], offset:Int, len_:Int, charArray2:Int[], offset2:Int, len2:Int, xOffset:Int)
        Self.myFontProcessor_t.process(graphics_l)
        Self.basicSetColorUtil.setBasicColorP(graphics_l, Self.getBasicColorP())
        Local y:Int = Self.getY()
        graphics_l.drawChars(charArray, offset, len_, Self.x_BasicHud, y, Self.hudGraphicsPosition_BasicHud_t.getAnchor())
        graphics_l.drawChars(charArray2, offset2, len2, Self.x_BasicHud + xOffset, y, Self.hudGraphicsPosition_BasicHud_t.getAnchor())
    End Method
    

    Method paintOffsetAndLength(graphics_l:Graphics, charArray:Int[], offset:Int, len_:Int)
        Self.myFontProcessor_t.process(graphics_l)
        Self.basicSetColorUtil.setBasicColorP(graphics_l, Self.getBasicColorP())
        Local y:Int = Self.getY()
        graphics_l.drawChars(charArray, offset, len_, Self.x_BasicHud, y, Self.hudGraphicsPosition_BasicHud_t.getAnchor())
    End Method
    

    Method paintString(graphics_l:Graphics, string__l:String)
        Self.myFontProcessor_t.process(graphics_l)
        Self.basicSetColorUtil.setBasicColorP(graphics_l, Self.getBasicColorP())
        Local y:Int = Self.getY() + Self.offsetY
        graphics_l.drawString(string__l, Self.x_BasicHud, y, Self.hudGraphicsPosition_BasicHud_t.getAnchor())
    End Method
End Type

Type BasicHud_S
    Global jinst:BasicHud_S

    Function jc:BasicHud_S()
        If jinst = Null Then
            jinst = New BasicHud_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

