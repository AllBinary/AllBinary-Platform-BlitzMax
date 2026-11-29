' Generated Code Do Not Modify
' package org.allbinary.game
' juses

Type BasicGameInfoFactory Extends JObject
    Field currentReleaseIndex:Int
    Field currentDestroyIndex:Int
    Field total:Int
    

    Method jinit_BasicGameInfoFactory:BasicGameInfoFactory()
        Return Self
    End Method
    

    Method init(total:Int)
        Self.currentReleaseIndex = 0
        Self.currentDestroyIndex = 0
        Self.total = total
    End Method
    

    Method isPeaked:Int()
        If Self.currentDestroyIndex >= Self.total Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method howManyLeft:Int()
        Return (Self.total - Self.currentDestroyIndex)
    End Method
End Type

Type BasicGameInfoFactory_S
    Global jinst:BasicGameInfoFactory_S
    Field SINGLETON:BasicGameInfoFactory

    Function jc:BasicGameInfoFactory_S()
        If jinst = Null Then
            jinst = New BasicGameInfoFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New BasicGameInfoFactory.jinit_BasicGameInfoFactory()
    End Method
    

    Function getInstance:BasicGameInfoFactory()
        Return BasicGameInfoFactory_S.jc().SINGLETON
    End Function
End Type

