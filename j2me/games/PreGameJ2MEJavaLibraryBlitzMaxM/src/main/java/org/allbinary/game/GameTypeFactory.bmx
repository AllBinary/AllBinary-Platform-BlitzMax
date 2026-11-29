' Generated Code Do Not Modify
' package org.allbinary.game
' juses GameType StringUtil

Type GameTypeFactory Extends JObject
    Field NULL_GAME_TYPE_ARRAY:GameType[]
    Field NONE:GameType
    Field SINGLE_PLAYER:GameType
    Field MULTI_PLAYER:GameType
    Field BOT:GameType

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameTypeFactory()
        Self.NULL_GAME_TYPE_ARRAY = New GameType[0]
        Self.NONE = New GameType.jinit_GameType(StringUtil_S.getInstance().NULL_STRING)
        Self.SINGLE_PLAYER = New GameType.jinit_GameType("Single Player")
        Self.MULTI_PLAYER = New GameType.jinit_GameType("Multi Player")
        Self.BOT = New GameType.jinit_GameType("Artificial Player")
    End Method

    Method jinit_GameTypeFactory:GameTypeFactory()
        Self.jfields_GameTypeFactory()
        Return Self
    End Method
End Type

Type GameTypeFactory_S
    Global jinst:GameTypeFactory_S
    Field instance:GameTypeFactory

    Function jc:GameTypeFactory_S()
        If jinst = Null Then
            jinst = New GameTypeFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GameTypeFactory.jinit_GameTypeFactory()
    End Method
    

    Function getInstance:GameTypeFactory()
        Return GameTypeFactory_S.jc().instance
    End Function
End Type

