' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses InitUpdatePaintable UpdateMyFontInterface FontDebugFactory BasicColorSetUtil AllBinaryGameCanvas Font UpdateMyFontProcessor MyFontProcessor BasicColorFactory BasicColor NullUtil Anchor Graphics DisplayInfoSingleton StringUtil StringMaker

Type StartIntermissionPaintable Extends InitUpdatePaintable Implements UpdateMyFontInterface
    Field fontDebugFactory_t:FontDebugFactory
    Field basicSetColorUtil:BasicColorSetUtil
    Field gameCanvas:AllBinaryGameCanvas
    Field stringArray:String[]
    Field fontSize:Int
    Field font_t:Font
    Field lastWidth:Int[]
    Field updateMyFontProcessor_StartIntermissionPaintable:MyFontProcessor
    Field myFontProcessor_StartIntermissionPaintable_t:MyFontProcessor
    Field basicColor_StartIntermissionPaintable_t:BasicColor
    Field color_StartIntermissionPaintable:Int
    Field lineYOffsetArray:Int[]
    Field hasChanged_StartIntermissionPaintable:Int
    Field anchor_StartIntermissionPaintable:Int
    Field fontHeightP:Int
    Field BEGIN_LEVEL_StartIntermissionPaintable:String
    Field EMPTY_STRING_StartIntermissionPaintable:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StartIntermissionPaintable()
        Self.fontDebugFactory_t = FontDebugFactory_S.getInstance()
        Self.basicSetColorUtil = BasicColorSetUtil_S.getInstance()
        Self.updateMyFontProcessor_StartIntermissionPaintable = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.myFontProcessor_StartIntermissionPaintable_t = Self.updateMyFontProcessor_StartIntermissionPaintable
        Self.basicColor_StartIntermissionPaintable_t = BasicColorFactory_S.getInstance().BLACK
        Self.lineYOffsetArray = NullUtil_S.getInstance().NULL_INT_ARRAY
        Self.hasChanged_StartIntermissionPaintable = True
        Self.anchor_StartIntermissionPaintable = Anchor_S.jc().TOP_LEFT
        Self.BEGIN_LEVEL_StartIntermissionPaintable = "Begin Level "
        Self.EMPTY_STRING_StartIntermissionPaintable = StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method jinit_StartIntermissionPaintable:StartIntermissionPaintable(gameCanvas:AllBinaryGameCanvas, stringArray:String[], basicColor_l:BasicColor, font_l:Font)
        Self.jinit_InitUpdatePaintable()
        Self.jfields_StartIntermissionPaintable()
        Self.gameCanvas = gameCanvas
        Self.stringArray = stringArray
        Self.lastWidth = New Int[Self.stringArray.Length]
        Self.setBasicColorP(basicColor_l)
        Self.color_StartIntermissionPaintable = basicColor_l.intValue()
        Self.fontSize = font_l.getSize()
        Self.font_t = font_l
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Self.fontHeightP = font_l.getHeight()
        Self.myFontProcessor_StartIntermissionPaintable_t = MyFontProcessor_S.getInstance()
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.myFontProcessor_StartIntermissionPaintable_t.process(graphics_l)
        Local existingFont:Font = graphics_l.getFont()
        Self.fontDebugFactory_t.setFont(Self.font_t, graphics_l)
        Local displayInfo:DisplayInfoSingleton = DisplayInfoSingleton_S.getInstance()
        Self.basicSetColorUtil.setBasicColorP3(graphics_l, Self.basicColor_StartIntermissionPaintable_t, Self.color_StartIntermissionPaintable)
        Local beginWidth:Int = 0
        If 1 Then
            Local index:Int = Self.lineYOffsetArray.Length - 1
            #jl1
            While index >= 0
            If Self.hasChanged_StartIntermissionPaintable Then
                Self.lastWidth[index] = (graphics_l.getFont().stringWidth(Self.stringArray[index]) Sar 1)
            End If
            beginWidth = Self.lastWidth[index]
            Local jhaN84038:Int = displayInfo.getLastHalfWidth() - beginWidth; graphics_l.drawString(Self.stringArray[index], jhaN84038, displayInfo.getLastHalfHeight() - Self.lineYOffsetArray[index], Self.anchor_StartIntermissionPaintable)
                index :- 1
            Wend
        End If
        Self.hasChanged_StartIntermissionPaintable = False
        Self.fontDebugFactory_t.setFont(existingFont, graphics_l)
    End Method
    

    Method update()
        Local level:Int = Self.gameCanvas.getLayerManager().getGameInfo().getCurrentLevel()
        Self.stringArray[0] = New StringMaker.jinit_StringMaker().append(Self.BEGIN_LEVEL_StartIntermissionPaintable).appendint(level).toString()
        If 1 Then
            Local index:Int = Self.stringArray.Length - 1
            #jl2
            While index >= 1
            Self.stringArray[index] = Self.EMPTY_STRING_StartIntermissionPaintable
                index :- 1
            Wend
        End If
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Self.basicColor_StartIntermissionPaintable_t = basicColor_l
    End Method
    

    Method getBasicColorP:BasicColor()
        Return Self.basicColor_StartIntermissionPaintable_t
    End Method
End Type

Type StartIntermissionPaintable_S
    Global jinst:StartIntermissionPaintable_S

    Function jc:StartIntermissionPaintable_S()
        If jinst = Null Then
            jinst = New StartIntermissionPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

