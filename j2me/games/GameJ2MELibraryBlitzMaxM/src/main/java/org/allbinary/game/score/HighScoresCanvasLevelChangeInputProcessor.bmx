' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses HighScoresCanvasInputProcessor UpdateMyFontInterface DisplayInfoSingleton UpdateMyFontProcessor MyFontProcessor Anchor HighScoresCanvas Font Graphics GameKeyEventHandler BasicArrayList GameKeyEventUtil Canvas

Type HighScoresCanvasLevelChangeInputProcessor Extends HighScoresCanvasInputProcessor Implements UpdateMyFontInterface
    Field displayInfoSingleton_HighScoresCanvasLevelChangeInputProcessor_t:DisplayInfoSingleton
    Field INSTRUCTIONS_HighScoresCanvasLevelChangeInputProcessor:String
    Field myFontProcessor_HighScoresCanvasLevelChangeInputProcessor_t:MyFontProcessor
    Field anchor_HighScoresCanvasLevelChangeInputProcessor:Int
    Field fontHeight_HighScoresCanvasLevelChangeInputProcessor:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HighScoresCanvasLevelChangeInputProcessor()
        Self.displayInfoSingleton_HighScoresCanvasLevelChangeInputProcessor_t = DisplayInfoSingleton_S.getInstance()
        Self.INSTRUCTIONS_HighScoresCanvasLevelChangeInputProcessor = "(Right = Next Track, Left = Previous Track)"
        Self.myFontProcessor_HighScoresCanvasLevelChangeInputProcessor_t = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.anchor_HighScoresCanvasLevelChangeInputProcessor = Anchor_S.jc().TOP_LEFT
        Self.fontHeight_HighScoresCanvasLevelChangeInputProcessor = 0
    End Method
    

    Method jinit_HighScoresCanvasLevelChangeInputProcessor:HighScoresCanvasLevelChangeInputProcessor(highScoresCanvas_l:HighScoresCanvas)
        Self.jinit_HighScoresCanvasInputProcessor(highScoresCanvas_l)
        Self.jfields_HighScoresCanvasLevelChangeInputProcessor()
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Self.fontHeight_HighScoresCanvasLevelChangeInputProcessor = font_l.getHeight()
        Self.myFontProcessor_HighScoresCanvasLevelChangeInputProcessor_t = MyFontProcessor_S.getInstance()
    End Method
    

    Method open()
        GameKeyEventHandler_S.getInstance().addListener(Self)
    End Method
    

    Method close()
        GameKeyEventHandler_S.getInstance().removeListener(Self)
    End Method
    

    Method update()
        Local list:BasicArrayList = Self.getGameKeyEventList()
        Local size:Int = list.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local anyType:Object = list.objectArray[index]
            Local key:Int = GameKeyEventUtil_S.getKey(anyType)
            If key = Canvas_S.jc().RIGHT Then
                Self.getHighScoresCanvas().getGameInfo().nextGameLevel()
            ElseIf key = Canvas_S.jc().LEFT Then
                Self.getHighScoresCanvas().getGameInfo().previousGameLevel()
            End If
            Self.getHighScoresCanvas().executeUpdate()
                index :+ 1
            Wend
        End If
        list.clear()
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.myFontProcessor_HighScoresCanvasLevelChangeInputProcessor_t.process(graphics_l)
        Local width:Int = Self.displayInfoSingleton_HighScoresCanvasLevelChangeInputProcessor_t.getLastWidth()
        Local topScoresWidth:Int = (graphics_l.getFont().stringWidth(Self.INSTRUCTIONS_HighScoresCanvasLevelChangeInputProcessor) Sar 1)
        graphics_l.drawString(Self.INSTRUCTIONS_HighScoresCanvasLevelChangeInputProcessor, (width Sar 1) - topScoresWidth, Self.fontHeight_HighScoresCanvasLevelChangeInputProcessor * 2, Self.anchor_HighScoresCanvasLevelChangeInputProcessor)
    End Method
End Type

Type HighScoresCanvasLevelChangeInputProcessor_S
    Global jinst:HighScoresCanvasLevelChangeInputProcessor_S

    Function jc:HighScoresCanvasLevelChangeInputProcessor_S()
        If jinst = Null Then
            jinst = New HighScoresCanvasLevelChangeInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

