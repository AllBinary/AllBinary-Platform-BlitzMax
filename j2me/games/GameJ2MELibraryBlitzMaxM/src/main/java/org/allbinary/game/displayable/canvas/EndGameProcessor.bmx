' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses Processor GameStateFactory AllBinaryGameCanvas NullPaintable HighScoresHelperBase HighScores NullHighScoresSingletonFactory Exception

Type EndGameProcessor Extends Processor
    Field gameStateFactory_t:GameStateFactory
    Field gameCanvas_EndGameProcessor:AllBinaryGameCanvas
    Field WAIT_EndGameProcessor:Long

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_EndGameProcessor()
        Self.gameStateFactory_t = GameStateFactory_S.getInstance()
        Self.WAIT_EndGameProcessor = 5000:Long
    End Method
    

    Method jinit_EndGameProcessor:EndGameProcessor(gameCanvas:AllBinaryGameCanvas)
        Self.jinit_Processor()
        Self.jfields_EndGameProcessor()
        Self.gameCanvas_EndGameProcessor = gameCanvas
        Return Self
    End Method
    

    Method process()
        If Self.gameCanvas_EndGameProcessor.isHighScoreSubmitted() Then
            If Self.gameCanvas_EndGameProcessor.getGameStateTimeHelper().isElapsedTNT(Self.WAIT_EndGameProcessor) Then
                If Self.gameCanvas_EndGameProcessor.getGameState() = Self.gameStateFactory_t.SHOW_END_RESULT_GAME_STATE Then
                    Local highScoresBase:HighScoresHelperBase = HighScoresHelperBase(Self.gameCanvas_EndGameProcessor.highScoresHelper)
                    Local highScores_l:HighScores = highScoresBase.getSelectedHighScores()
                    If highScores_l <> NullHighScoresSingletonFactory_S.getInstance() Then
                        highScoresBase.selectHighScores()
                        Self.gameCanvas_EndGameProcessor.getRealHighScoresPaintable().setHighScores(highScores_l)
                        Self.gameCanvas_EndGameProcessor.setGameState(Self.gameStateFactory_t.SHOW_HIGH_SCORE_GAME_STATE)
                        Self.gameCanvas_EndGameProcessor.setHighScoresPaintable(Self.gameCanvas_EndGameProcessor.getRealHighScoresPaintable())
                    End If
                ElseIf Self.gameCanvas_EndGameProcessor.getGameState() = Self.gameStateFactory_t.SHOW_HIGH_SCORE_GAME_STATE Then
                    Self.gameCanvas_EndGameProcessor.setGameState(Self.gameStateFactory_t.SHOW_END_RESULT_GAME_STATE)
                    Self.gameCanvas_EndGameProcessor.setHighScoresPaintable(NullPaintable_S.getInstance())
                End If
            End If
        End If
    End Method
End Type

Type EndGameProcessor_S
    Global jinst:EndGameProcessor_S

    Function jc:EndGameProcessor_S()
        If jinst = Null Then
            jinst = New EndGameProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

