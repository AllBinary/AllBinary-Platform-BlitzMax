' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses HighScoresResultsListener HighScores

Interface HighScoresHelperBaseInterface Extends HighScoresResultsListener
    Method setSelectedHighScores(selectedHighScores:HighScores)
    Method getHighScoresArray:HighScores[]()
    Method getSelectedHighScores:HighScores()
End Interface

Type HighScoresHelperBaseInterface_S
    Global jinst:HighScoresHelperBaseInterface_S

    Function jc:HighScoresHelperBaseInterface_S()
        If jinst = Null Then
            jinst = New HighScoresHelperBaseInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

