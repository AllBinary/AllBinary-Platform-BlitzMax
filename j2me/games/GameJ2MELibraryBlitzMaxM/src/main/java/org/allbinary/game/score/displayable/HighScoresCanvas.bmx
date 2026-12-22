' Generated Code Do Not Modify
' package org.allbinary.game.score.displayable
' juses GameCommandCanvas HighScoresResultsListener NullPaintable Paintable HighScoreCommandsFactory SimpleTextPaintable BasicColorFactory HighScoresPaintable HighScoresFactoryInterface ColorFillBasePaintable HighScoresHelperBase GameInfo HighScoresCanvasInputProcessor Command ColorFillPaintableFactory NoHighScoresFactory SecondaryThreadPool HighScoreRunnable CommandListener AllBinaryGameLayerManager HighScoresCanvasInputProcessorFactoryInterface Exception GameCommandsFactory Graphics StringMaker HighScores NullHighScoresSingletonFactory

Type HighScoresCanvas Extends GameCommandCanvas Implements HighScoresResultsListener
    Field paintable_HighScoresCanvas_t:Paintable
    Field highScoreCommandsFactory_HighScoresCanvas_t:HighScoreCommandsFactory
    Field waitPaintable_HighScoresCanvas:SimpleTextPaintable
    Field highScoresPaintable_HighScoresCanvas_t:HighScoresPaintable
    Field highScoresFactoryInterface_HighScoresCanvas_t:HighScoresFactoryInterface
    Field colorFillPaintable:ColorFillBasePaintable
    Field highScoresHelper_HighScoresCanvas:HighScoresHelperBase
    Field gameInfo_HighScoresCanvas_t:GameInfo
    Field highScoresCanvasInputProcessor_HighScoresCanvas_t:HighScoresCanvasInputProcessor
    Field currentCommand_HighScoresCanvas:Command
    Field hasPainted:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HighScoresCanvas()
        Self.paintable_HighScoresCanvas_t = NullPaintable_S.getInstance()
        Self.highScoreCommandsFactory_HighScoresCanvas_t = HighScoreCommandsFactory_S.getInstance()
        Self.waitPaintable_HighScoresCanvas = New SimpleTextPaintable.jinit_SimpleTextPaintable(Self.commonStrings_t.PLEASE_WAIT_FOR_SERVER, BasicColorFactory_S.getInstance().WHITE)
        Self.highScoresHelper_HighScoresCanvas = New HighScoresHelperBase.jinit_HighScoresHelperBase()
        Self.currentCommand_HighScoresCanvas = Self.highScoreCommandsFactory_HighScoresCanvas_t.HIGH_SCORE_COMMANDS[0]
        Self.hasPainted = False
    End Method
    

    Method jinit_HighScoresCanvas:HighScoresCanvas(commandListener_l:CommandListener, allBinaryGameLayerManager_l:AllBinaryGameLayerManager, gameInfo_l:GameInfo, paintable_l:HighScoresPaintable, highScoresFactoryInterface_l:HighScoresFactoryInterface, highScoresCanvasInputProcessorFactoryInterface_l:HighScoresCanvasInputProcessorFactoryInterface)
        Self.jinit_GameCommandCanvas(commandListener_l, HighScoresCanvas_S.jc().NAME, allBinaryGameLayerManager_l.getBackgroundBasicColor(), allBinaryGameLayerManager_l.getForegroundBasicColor())
        Self.jfields_HighScoresCanvas()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR_t)
        Self.highScoresPaintable_HighScoresCanvas_t = paintable_l
        Self.highScoresFactoryInterface_HighScoresCanvas_t = highScoresFactoryInterface_l
        Self.highScoresCanvasInputProcessor_HighScoresCanvas_t = highScoresCanvasInputProcessorFactoryInterface_l.getInstance(Self)
        Self.gameInfo_HighScoresCanvas_t = gameInfo_l
        Self.waitPaintable_HighScoresCanvas.setBasicColorP(allBinaryGameLayerManager_l.getForegroundBasicColor())
        Self.getHighScoresPaintable().setBasicColorP(allBinaryGameLayerManager_l.getForegroundBasicColor())
        Self.colorFillPaintable = ColorFillPaintableFactory_S.getInstance().getInstance(allBinaryGameLayerManager_l.getBackgroundBasicColor(), False)
        If Self.highScoresHelper_HighScoresCanvas.getHighScoresArray().Length = NoHighScoresFactory_S.getInstance().NO_HIGH_SCORES.Length Then
            Self.setPaintable(Self.waitPaintable_HighScoresCanvas)
        Else
            Self.logUtil_t.putF("Show HighScores that are already loaded", Self, Self.commonStrings_t.CONSTRUCTOR_t)
            Self.updateCommand(Self.currentCommand_HighScoresCanvas)
            Self.setPaintable(Self.getHighScoresPaintable())
        End If
        SecondaryThreadPool_S.getInstance().runTask(New HighScoreRunnable.jinit_HighScoreRunnable(Self))
        Return Self
    End Method
    

    Method initCommands(cmdListener:CommandListener)
        Self.removeAllCommands()
        Self.addCommand(GameCommandsFactory_S.getInstance().CLOSE_AND_SHOW_GAME_CANVAS)
        Self.setCommandListener(cmdListener)
    End Method
    

    Method open()
        Super.open()
        Self.highScoresCanvasInputProcessor_HighScoresCanvas_t.open()
    End Method
    

    Method close()
        Super.close()
        Self.highScoresCanvasInputProcessor_HighScoresCanvas_t.close()
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.colorFillPaintable.paint(graphics_l)
        Self.paintable_HighScoresCanvas_t.paint(graphics_l)
        If Object(Self.waitPaintable_HighScoresCanvas) <> Object(Self.paintable_HighScoresCanvas_t) Then
            Self.highScoresCanvasInputProcessor_HighScoresCanvas_t.paint(graphics_l)
        End If
        Super.paint(graphics_l)
        Self.hasPainted = True
    End Method
    

    Method executeUpdate()
        Try
            Self.highScoresFactoryInterface_HighScoresCanvas_t.fetchHighScores(Self.getGameInfo(), Self)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.UPDATE, e)
        End Try
    End Method
    

    Method getHighScoresPaintable:HighScoresPaintable()
        Return Self.highScoresPaintable_HighScoresCanvas_t
    End Method
    

    Method setHighScoresArray(highScoresArray:HighScores[])
        Try
            If highScoresArray <> Null Then
                Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.commonStrings_t.START).appendint(highScoresArray.Length).toString(), Self, "setHighScoresArray")
            Else
                Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "setHighScoresArray")
            End If
            Self.highScoresHelper_HighScoresCanvas.setHighScoresArray(highScoresArray)
            Self.updateCommand(Self.currentCommand_HighScoresCanvas)
            Self.setPaintable(Self.getHighScoresPaintable())
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.UPDATE, e)
        End Try
    End Method
    

    Method updateCommand(command_l:Command)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.commonStrings_t.START).append(Self.stringUtil_t.toString(command_l)).toString(), Self, Self.commonStrings_t.UPDATE)
        Local gameCommandsFactory_l:GameCommandsFactory = GameCommandsFactory_S.getInstance()
        If Self.highScoreCommandsFactory_HighScoresCanvas_t.isHighScoreCommand(command_l) Then
            Local index:Int = Self.highScoreCommandsFactory_HighScoresCanvas_t.getIndex(command_l)
            Local nextIndex:Int = index + 1
            Local highScoresArray:HighScores[] = Self.highScoresHelper_HighScoresCanvas.getHighScoresArray()
            If nextIndex >= highScoresArray.Length Then
                nextIndex = 0
            End If
            If highScoresArray.Length > 0 Then
                Self.getHighScoresPaintable().setHighScores(highScoresArray[index])
            Else
                Self.getHighScoresPaintable().setHighScores(NullHighScoresSingletonFactory_S.getInstance())
            End If
            If index <> nextIndex Then
                Self.removeAllCommands()
                Self.addCommand(gameCommandsFactory_l.CLOSE_AND_SHOW_GAME_CANVAS)
                Self.addCommand(Self.highScoreCommandsFactory_HighScoresCanvas_t.HIGH_SCORE_COMMANDS[nextIndex])
            End If
        End If
        Self.currentCommand_HighScoresCanvas = command_l
        Self.close()
        Super.initMenu()
        Self.open()
        Self.repaintBehavior_t.onChangeRepaint(Self)
    End Method
    

    Method getGameInfo:GameInfo()
        Return Self.gameInfo_HighScoresCanvas_t
    End Method
    

    Method setPaintable(paintable_l:Paintable)
        Self.paintable_HighScoresCanvas_t = paintable_l
        Self.repaintBehavior_t.onChangeRepaint(Self)
    End Method
End Type

Type HighScoresCanvas_S
    Global jinst:HighScoresCanvas_S
    Field NAME:String

    Function jc:HighScoresCanvas_S()
        If jinst = Null Then
            jinst = New HighScoresCanvas_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "HighScoresCanvas"
    End Method
End Type

