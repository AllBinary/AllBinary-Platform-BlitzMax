' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses PlayerGameInput HighScoresCanvas BasicArrayListD GameKeyEvent Graphics

Type HighScoresCanvasInputProcessor Extends PlayerGameInput
    Field highScoresCanvas_HighScoresCanvasInputProcessor_t:HighScoresCanvas
    

    Method jinit_HighScoresCanvasInputProcessor:HighScoresCanvasInputProcessor(highScoresCanvas_l:HighScoresCanvas)
        Self.jinit_PlayerGameInput(New BasicArrayListD.jinit_BasicArrayListD(), New BasicArrayListD.jinit_BasicArrayListD(), -1)
        Self.highScoresCanvas_HighScoresCanvasInputProcessor_t = highScoresCanvas_l
        Return Self
    End Method
    

    Method open()
    End Method
    

    Method close()
    End Method
    

    Method onPressGameKeyEvent(gameKeyEvent_l:GameKeyEvent)
        Super.onPressGameKeyEvent(gameKeyEvent_l)
        Self.update()
    End Method
    

    Method onDownGameKeyEvent(gameKeyEvent_l:GameKeyEvent)
        Super.onDownGameKeyEvent(gameKeyEvent_l)
        Self.update()
    End Method
    

    Method onUpGameKeyEvent(gameKeyEvent_l:GameKeyEvent)
        Super.onUpGameKeyEvent(gameKeyEvent_l)
        Self.update()
    End Method
    

    Method paint(graphics_l:Graphics)
    End Method
    

    Method getHighScoresCanvas:HighScoresCanvas()
        Return Self.highScoresCanvas_HighScoresCanvasInputProcessor_t
    End Method
End Type

Type HighScoresCanvasInputProcessor_S
    Global jinst:HighScoresCanvasInputProcessor_S

    Function jc:HighScoresCanvasInputProcessor_S()
        If jinst = Null Then
            jinst = New HighScoresCanvasInputProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

