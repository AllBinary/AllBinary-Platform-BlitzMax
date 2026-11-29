' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses Command StringUtil

Type HighScoreCommands Extends JObject
    Field DISPLAY:Command
    Field PERSONAL:Command
    Field WORLD:Command

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HighScoreCommands()
        Self.DISPLAY = New Command.jinit_Command("Scores", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 1)
        Self.PERSONAL = New Command.jinit_Command("Personal", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 1)
        Self.WORLD = New Command.jinit_Command("World", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 1)
    End Method

    Method jinit_HighScoreCommands:HighScoreCommands()
        Self.jfields_HighScoreCommands()
        Return Self
    End Method
End Type

Type HighScoreCommands_S
    Global jinst:HighScoreCommands_S
    Field instance:HighScoreCommands

    Function jc:HighScoreCommands_S()
        If jinst = Null Then
            jinst = New HighScoreCommands_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New HighScoreCommands.jinit_HighScoreCommands()
    End Method
    

    Function getInstance:HighScoreCommands()
        Return HighScoreCommands_S.jc().instance
    End Function
End Type

