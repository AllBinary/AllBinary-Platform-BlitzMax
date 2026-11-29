' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses HighScoresFactoryInterface CommonStrings RuntimeException GameInfo HighScoresResultsListener HighScoresHelperBaseInterface

Type HighScoresBase Extends JObject Implements HighScoresFactoryInterface
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HighScoresBase()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_HighScoresBase:HighScoresBase()
        Self.jfields_HighScoresBase()
        Return Self
    End Method
    

    Method fetchHighScores(gameInfo_l:GameInfo, highScoresResultsListener_l:HighScoresResultsListener)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method fetchHighScoresPreload(gameInfo_l:GameInfo, highScoresResultsListener_l:HighScoresResultsListener, preload:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method createHighScoresHelper:HighScoresHelperBaseInterface()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type HighScoresBase_S
    Global jinst:HighScoresBase_S

    Function jc:HighScoresBase_S()
        If jinst = Null Then
            jinst = New HighScoresBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

