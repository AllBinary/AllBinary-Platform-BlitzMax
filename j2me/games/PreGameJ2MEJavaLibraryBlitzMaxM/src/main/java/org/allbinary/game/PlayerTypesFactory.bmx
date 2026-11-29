' Generated Code Do Not Modify
' package org.allbinary.game
' juses PlayerType

Type PlayerTypesFactory Extends JObject
    Field PLAYER_TYPE_ONE:PlayerType
    Field PLAYER_TYPE_TWO:PlayerType
    Field PLAYER_TYPE_THREE:PlayerType

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PlayerTypesFactory()
        Self.PLAYER_TYPE_ONE = New PlayerType.jinit_PlayerType("Player Type One", 0)
        Self.PLAYER_TYPE_TWO = New PlayerType.jinit_PlayerType("Player Type Two", 1)
        Self.PLAYER_TYPE_THREE = New PlayerType.jinit_PlayerType("Player Type Three", 2)
    End Method

    Method jinit_PlayerTypesFactory:PlayerTypesFactory()
        Self.jfields_PlayerTypesFactory()
        Return Self
    End Method
End Type

Type PlayerTypesFactory_S
    Global jinst:PlayerTypesFactory_S
    Field SINGLETON:PlayerTypesFactory

    Function jc:PlayerTypesFactory_S()
        If jinst = Null Then
            jinst = New PlayerTypesFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New PlayerTypesFactory.jinit_PlayerTypesFactory()
    End Method
    

    Function getInstance:PlayerTypesFactory()
        Return PlayerTypesFactory_S.jc().SINGLETON
    End Function
End Type

