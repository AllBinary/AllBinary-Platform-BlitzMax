' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses HighScores

Interface HighScoresResultsListener
    Method setHighScoresArray(highScoresArrayP:HighScores[])
End Interface

Type HighScoresResultsListener_S
    Global jinst:HighScoresResultsListener_S

    Function jc:HighScoresResultsListener_S()
        If jinst = Null Then
            jinst = New HighScoresResultsListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

