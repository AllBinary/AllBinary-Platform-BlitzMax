' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses LogUtil Command Exception

Type HighScoreCommandsBaseFactory Extends JObject
    Field logUtil_t:LogUtil
    Field HIGH_SCORE_COMMANDS:Command[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HighScoreCommandsBaseFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_HighScoreCommandsBaseFactory:HighScoreCommandsBaseFactory(HIGH_SCORE_COMMANDS:Command[])
        Self.jfields_HighScoreCommandsBaseFactory()
        Self.HIGH_SCORE_COMMANDS = HIGH_SCORE_COMMANDS
        Return Self
    End Method
    

    Method isHighScoreCommand:Int(command_l:Command)
        If 1 Then
            Local index:Int = Self.HIGH_SCORE_COMMANDS.Length - 1
            #jl1
            While index >= 0
            If command_l = Self.HIGH_SCORE_COMMANDS[index] Then
                Return True
            End If
                index :- 1
            Wend
        End If
        Return False
    End Method
    

    Method getIndex:Int(command_l:Command)
        If 1 Then
            Local index:Int = Self.HIGH_SCORE_COMMANDS.Length - 1
            #jl2
            While index >= 0
            If command_l = Self.HIGH_SCORE_COMMANDS[index] Then
                Return index
            End If
                index :- 1
            Wend
        End If
        Throw New Exception.jinit_Exception("No Such Command")
    End Method
End Type

Type HighScoreCommandsBaseFactory_S
    Global jinst:HighScoreCommandsBaseFactory_S

    Function jc:HighScoreCommandsBaseFactory_S()
        If jinst = Null Then
            jinst = New HighScoreCommandsBaseFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

