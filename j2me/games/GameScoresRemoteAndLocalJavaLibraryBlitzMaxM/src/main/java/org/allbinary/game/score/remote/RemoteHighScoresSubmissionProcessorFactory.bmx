' Generated Code Do Not Modify
' package org.allbinary.game.score.remote
' juses RemoteHighScoresSubmissionProcessor RemoteHighScoresSubmissionProcessorInterface

Type RemoteHighScoresSubmissionProcessorFactory Extends JObject

    Method jinit_RemoteHighScoresSubmissionProcessorFactory:RemoteHighScoresSubmissionProcessorFactory()
        Return Self
    End Method
End Type

Type RemoteHighScoresSubmissionProcessorFactory_S
    Global jinst:RemoteHighScoresSubmissionProcessorFactory_S
    Field SINGLETON:RemoteHighScoresSubmissionProcessorInterface

    Function jc:RemoteHighScoresSubmissionProcessorFactory_S()
        If jinst = Null Then
            jinst = New RemoteHighScoresSubmissionProcessorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New RemoteHighScoresSubmissionProcessor.jinit_RemoteHighScoresSubmissionProcessor()
    End Method
    

    Function getInstance:RemoteHighScoresSubmissionProcessorInterface()
        Return RemoteHighScoresSubmissionProcessorFactory_S.jc().SINGLETON
    End Function
End Type

