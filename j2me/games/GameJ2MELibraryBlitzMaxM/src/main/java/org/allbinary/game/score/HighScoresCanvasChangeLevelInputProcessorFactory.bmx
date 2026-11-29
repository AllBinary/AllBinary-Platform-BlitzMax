' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses HighScoresCanvasInputProcessorFactoryInterface HighScoresCanvasLevelChangeInputProcessor HighScoresCanvasInputProcessor HighScoresCanvas

Type HighScoresCanvasChangeLevelInputProcessorFactory Extends JObject Implements HighScoresCanvasInputProcessorFactoryInterface

    Method jinit_HighScoresCanvasChangeLevelInputProcessorFactory:HighScoresCanvasChangeLevelInputProcessorFactory()
        Return Self
    End Method
    

    Method getInstance:HighScoresCanvasInputProcessor(highScoresCanvas_l:HighScoresCanvas)
        Return New HighScoresCanvasLevelChangeInputProcessor.jinit_HighScoresCanvasLevelChangeInputProcessor(highScoresCanvas_l)
    End Method
End Type

Type HighScoresCanvasChangeLevelInputProcessorFactory_S
    Global jinst:HighScoresCanvasChangeLevelInputProcessorFactory_S

    Function jc:HighScoresCanvasChangeLevelInputProcessorFactory_S()
        If jinst = Null Then
            jinst = New HighScoresCanvasChangeLevelInputProcessorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

