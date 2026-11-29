' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses Paintable ColorChangeListener UpdateMyFontInterface DisplayInfoSingleton UpdateMyFontProcessor MyFontProcessor BasicColorFactory BasicColor NullHighScoresSingletonFactory HighScores Anchor Font Graphics ColorChangeEvent AllBinaryEventObject BasicArrayList HighScore

Type HighScoresPaintable Extends Paintable Implements ColorChangeListener, UpdateMyFontInterface
    Field displayInfoSingleton_HighScoresPaintable_t:DisplayInfoSingleton
    Field myFontProcessor_HighScoresPaintable_t:MyFontProcessor
    Field basicColor_HighScoresPaintable_t:BasicColor
    Field highScores_HighScoresPaintable_t:HighScores
    Field anchor_HighScoresPaintable:Int
    Field charHeight_HighScoresPaintable:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HighScoresPaintable()
        Self.displayInfoSingleton_HighScoresPaintable_t = DisplayInfoSingleton_S.getInstance()
        Self.myFontProcessor_HighScoresPaintable_t = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.basicColor_HighScoresPaintable_t = BasicColorFactory_S.getInstance().WHITE
        Self.highScores_HighScoresPaintable_t = NullHighScoresSingletonFactory_S.getInstance()
        Self.anchor_HighScoresPaintable = Anchor_S.jc().TOP_LEFT
    End Method
    

    Method jinit_HighScoresPaintable:HighScoresPaintable()
        Self.jinit_Paintable()
        Self.jfields_HighScoresPaintable()
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Local font_l:Font = graphics_l.getFont()
        Self.charHeight_HighScoresPaintable = font_l.getHeight()
        Self.myFontProcessor_HighScoresPaintable_t = MyFontProcessor_S.getInstance()
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        Local colorChangeEvent_l:ColorChangeEvent = ColorChangeEvent(eventObject)
        Self.basicColor_HighScoresPaintable_t = colorChangeEvent_l.getBasicColorP()
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.myFontProcessor_HighScoresPaintable_t.process(graphics_l)
        Local width:Int = Self.displayInfoSingleton_HighScoresPaintable_t.getLastWidth()
        Local height:Int = Self.displayInfoSingleton_HighScoresPaintable_t.getLastHeight()
        graphics_l.setColor(Self.getBasicColorP().intValue())
        Local heading:String = Self.highScores_HighScoresPaintable_t.getHeading()
        Local topScoresWidth:Int = (graphics_l.getFont().stringWidth(heading) Sar 1)
        Local charHeight:Int = Self.charHeight_HighScoresPaintable
        graphics_l.drawString(heading, (width Sar 1) - topScoresWidth, charHeight, Self.anchor_HighScoresPaintable)
        graphics_l.drawString(Self.highScores_HighScoresPaintable_t.getColumnOneHeading(), 10, charHeight * 3, Self.anchor_HighScoresPaintable)
        Local columnTwoHeading:String = Self.highScores_HighScoresPaintable_t.getColumnTwoHeading()
        Local columnTwoHeadingWidth:Int = graphics_l.getFont().stringWidth(columnTwoHeading)
        graphics_l.drawString(columnTwoHeading, (width - 10) - columnTwoHeadingWidth, charHeight * 3, Self.anchor_HighScoresPaintable)
        Local index:Int = 4
        Local largestSecondColumnWidth:Int = columnTwoHeadingWidth
        Local list:BasicArrayList = Self.highScores_HighScoresPaintable_t.getList()
        Local size:Int = list.size()
        Local vectorIndex:Int = 0
        Local highScore_l:HighScore
        #jl1
        While (vectorIndex < size) And ((charHeight * index) < (height - (charHeight * 2)))
            highScore_l = HighScore(list.objectArray[vectorIndex])
            Local nextScoreWidth:Int = graphics_l.getFont().stringWidth(highScore_l.getScoreString())
            If nextScoreWidth > largestSecondColumnWidth Then
                largestSecondColumnWidth = nextScoreWidth
            End If
            vectorIndex :+ 1
        Wend
        vectorIndex = 0
        #jl2
        While (vectorIndex < size) And ((charHeight * index) < (height - (charHeight * 2)))
            highScore_l = HighScore(list.objectArray[vectorIndex])
            graphics_l.drawString(highScore_l.getName(), 10, charHeight * index, Self.anchor_HighScoresPaintable)
            graphics_l.drawString(highScore_l.getScoreString(), (width - 10) - largestSecondColumnWidth, charHeight * index, Self.anchor_HighScoresPaintable)
            index :+ 1
            vectorIndex :+ 1
        Wend
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Self.basicColor_HighScoresPaintable_t = basicColor_l
    End Method
    

    Method getBasicColorP:BasicColor()
        Return Self.basicColor_HighScoresPaintable_t
    End Method
    

    Method setHighScores(highScores_l:HighScores)
        Self.highScores_HighScoresPaintable_t = highScores_l
    End Method
End Type

Type HighScoresPaintable_S
    Global jinst:HighScoresPaintable_S

    Function jc:HighScoresPaintable_S()
        If jinst = Null Then
            jinst = New HighScoresPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

