' Generated Code Do Not Modify
' package org.allbinary.game.state
' juses

Type GameState Extends JObject
    Field name_GameState:String
    

    Method jinit_GameState:GameState(name:String, state:Int)
        Self.name_GameState = name
        Return Self
    End Method
    

    Method toString:String()
        Return Self.name_GameState
    End Method
End Type

Type GameState_S
    Global jinst:GameState_S

    Function jc:GameState_S()
        If jinst = Null Then
            jinst = New GameState_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

