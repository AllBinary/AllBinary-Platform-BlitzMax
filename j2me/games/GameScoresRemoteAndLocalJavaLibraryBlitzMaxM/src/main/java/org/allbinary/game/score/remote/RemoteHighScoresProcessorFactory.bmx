' Generated Code Do Not Modify
' package org.allbinary.game.score.remote
' juses RemoteHighScoresProcessor RemoteHighScoresProcessorInterface

Type RemoteHighScoresProcessorFactory Extends JObject

    Method jinit_RemoteHighScoresProcessorFactory:RemoteHighScoresProcessorFactory()
        Return Self
    End Method
End Type

Type RemoteHighScoresProcessorFactory_S
    Global jinst:RemoteHighScoresProcessorFactory_S
    Field SINGLETON:RemoteHighScoresProcessorInterface

    Function jc:RemoteHighScoresProcessorFactory_S()
        If jinst = Null Then
            jinst = New RemoteHighScoresProcessorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New RemoteHighScoresProcessor.jinit_RemoteHighScoresProcessor()
    End Method
    

    Function getInstance:RemoteHighScoresProcessorInterface()
        Return RemoteHighScoresProcessorFactory_S.jc().SINGLETON
    End Function
End Type

