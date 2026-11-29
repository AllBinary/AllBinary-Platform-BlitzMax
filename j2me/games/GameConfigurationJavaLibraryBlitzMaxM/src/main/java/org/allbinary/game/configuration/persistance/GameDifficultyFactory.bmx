' Generated Code Do Not Modify
' package org.allbinary.game.configuration.persistance
' juses

Type GameDifficultyFactory Extends JObject
    Field level_GameDifficultyFactory:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameDifficultyFactory()
        Self.level_GameDifficultyFactory = 0
    End Method

    Method jinit_GameDifficultyFactory:GameDifficultyFactory()
        Self.jfields_GameDifficultyFactory()
        Return Self
    End Method
    

    Method setLevel(level:Int)
        Self.level_GameDifficultyFactory = level
    End Method
    

    Method getLevel:Int()
        Return Self.level_GameDifficultyFactory
    End Method
End Type

Type GameDifficultyFactory_S
    Global jinst:GameDifficultyFactory_S
    Field instance:GameDifficultyFactory

    Function jc:GameDifficultyFactory_S()
        If jinst = Null Then
            jinst = New GameDifficultyFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GameDifficultyFactory.jinit_GameDifficultyFactory()
    End Method
    

    Function getInstance:GameDifficultyFactory()
        Return GameDifficultyFactory_S.jc().instance
    End Function
End Type

