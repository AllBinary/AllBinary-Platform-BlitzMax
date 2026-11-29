' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses GameInfo HighScoresResultsListener HighScoresHelperBaseInterface

Interface HighScoresFactoryInterface
    Method fetchHighScores(gameInfo_l:GameInfo, highScoresResultsListener_l:HighScoresResultsListener)
    Method fetchHighScoresPreload(gameInfo_l:GameInfo, highScoresResultsListener_l:HighScoresResultsListener, preload:Int)
    Method createHighScoresHelper:HighScoresHelperBaseInterface()
End Interface

Type HighScoresFactoryInterface_S
    Global jinst:HighScoresFactoryInterface_S

    Function jc:HighScoresFactoryInterface_S()
        If jinst = Null Then
            jinst = New HighScoresFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

