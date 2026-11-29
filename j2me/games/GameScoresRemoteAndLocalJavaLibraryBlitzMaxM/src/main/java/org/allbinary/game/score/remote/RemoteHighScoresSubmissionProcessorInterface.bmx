' Generated Code Do Not Modify
' package org.allbinary.game.score.remote
' juses RemoteHighScores AbeClientInformationInterface HighScore

Interface RemoteHighScoresSubmissionProcessorInterface
    Method process(remoteHighScores_l:RemoteHighScores, abeClientInformation:AbeClientInformationInterface, highScore_l:HighScore)
End Interface

Type RemoteHighScoresSubmissionProcessorInterface_S
    Global jinst:RemoteHighScoresSubmissionProcessorInterface_S

    Function jc:RemoteHighScoresSubmissionProcessorInterface_S()
        If jinst = Null Then
            jinst = New RemoteHighScoresSubmissionProcessorInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

