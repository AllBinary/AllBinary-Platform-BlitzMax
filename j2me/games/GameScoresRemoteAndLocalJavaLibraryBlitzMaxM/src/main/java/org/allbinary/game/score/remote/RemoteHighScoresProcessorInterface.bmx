' Generated Code Do Not Modify
' package org.allbinary.game.score.remote
' juses RemoteHighScores AbeClientInformationInterface GameInfo Exception

Interface RemoteHighScoresProcessorInterface
    Method process(remoteHighScores_l:RemoteHighScores, abeClientInformation:AbeClientInformationInterface, gameInfo_l:GameInfo)
End Interface

Type RemoteHighScoresProcessorInterface_S
    Global jinst:RemoteHighScoresProcessorInterface_S

    Function jc:RemoteHighScoresProcessorInterface_S()
        If jinst = Null Then
            jinst = New RemoteHighScoresProcessorInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

