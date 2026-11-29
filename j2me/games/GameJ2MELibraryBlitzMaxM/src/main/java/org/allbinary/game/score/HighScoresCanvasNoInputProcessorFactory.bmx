' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses HighScoresCanvasInputProcessorFactoryInterface HighScoresCanvasInputProcessor HighScoresCanvas

Type HighScoresCanvasNoInputProcessorFactory Extends JObject Implements HighScoresCanvasInputProcessorFactoryInterface

    Method jinit_HighScoresCanvasNoInputProcessorFactory:HighScoresCanvasNoInputProcessorFactory()
        Return Self
    End Method
    

    Method getInstance:HighScoresCanvasInputProcessor(highScoresCanvas_l:HighScoresCanvas)
        Return New HighScoresCanvasInputProcessor.jinit_HighScoresCanvasInputProcessor(highScoresCanvas_l)
    End Method
End Type

Type HighScoresCanvasNoInputProcessorFactory_S
    Global jinst:HighScoresCanvasNoInputProcessorFactory_S

    Function jc:HighScoresCanvasNoInputProcessorFactory_S()
        If jinst = Null Then
            jinst = New HighScoresCanvasNoInputProcessorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

