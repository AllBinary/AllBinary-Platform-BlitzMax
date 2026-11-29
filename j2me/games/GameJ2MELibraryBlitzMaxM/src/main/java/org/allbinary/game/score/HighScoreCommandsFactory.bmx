' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses HighScoreCommandsBaseFactory Command HighScoreCommands

Type HighScoreCommandsFactory Extends HighScoreCommandsBaseFactory
    

    Method jinit_HighScoreCommandsFactory:HighScoreCommandsFactory()
        Self.jinit_HighScoreCommandsBaseFactory([Command(HighScoreCommands_S.getInstance().PERSONAL), Command(HighScoreCommands_S.getInstance().WORLD)])
        Return Self
    End Method
End Type

Type HighScoreCommandsFactory_S
    Global jinst:HighScoreCommandsFactory_S
    Field instance:HighScoreCommandsFactory

    Function jc:HighScoreCommandsFactory_S()
        If jinst = Null Then
            jinst = New HighScoreCommandsFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New HighScoreCommandsFactory.jinit_HighScoreCommandsFactory()
    End Method
    

    Function getInstance:HighScoreCommandsFactory()
        Return HighScoreCommandsFactory_S.jc().instance
    End Function
End Type

