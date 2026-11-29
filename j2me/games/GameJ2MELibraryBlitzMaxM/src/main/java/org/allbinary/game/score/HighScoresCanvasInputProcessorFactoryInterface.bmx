' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses HighScoresCanvasInputProcessor HighScoresCanvas

Interface HighScoresCanvasInputProcessorFactoryInterface
    Method getInstance:HighScoresCanvasInputProcessor(highScoresCanvas_l:HighScoresCanvas)
End Interface

Type HighScoresCanvasInputProcessorFactoryInterface_S
    Global jinst:HighScoresCanvasInputProcessorFactoryInterface_S

    Function jc:HighScoresCanvasInputProcessorFactoryInterface_S()
        If jinst = Null Then
            jinst = New HighScoresCanvasInputProcessorFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

