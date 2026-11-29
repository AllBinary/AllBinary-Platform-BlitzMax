' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses BasicArrayList HighScore Exception

Interface HighScoresInterface
    Method getList:BasicArrayList()
    Method addHighScore(newHighScore:HighScore)
    Method getTotal:Int()
    Method isBestScore:Int(newHighScore:HighScore)
End Interface

Type HighScoresInterface_S
    Global jinst:HighScoresInterface_S

    Function jc:HighScoresInterface_S()
        If jinst = Null Then
            jinst = New HighScoresInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

