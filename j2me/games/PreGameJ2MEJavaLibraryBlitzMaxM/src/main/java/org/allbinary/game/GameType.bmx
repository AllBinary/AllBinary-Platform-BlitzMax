' Generated Code Do Not Modify
' package org.allbinary.game
' juses

Type GameType Extends JObject
    Field name_GameType:String
    

    Method jinit_GameType:GameType(name:String)
        Self.name_GameType = name
        Return Self
    End Method
    

    Method toString:String()
        Return Self.name_GameType
    End Method
End Type

Type GameType_S
    Global jinst:GameType_S

    Function jc:GameType_S()
        If jinst = Null Then
            jinst = New GameType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

