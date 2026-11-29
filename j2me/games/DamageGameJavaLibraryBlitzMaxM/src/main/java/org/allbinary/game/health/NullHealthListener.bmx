' Generated Code Do Not Modify
' package org.allbinary.game.health
' juses HealthListenerInterface

Type NullHealthListener Extends JObject Implements HealthListenerInterface

    Method jinit_NullHealthListener:NullHealthListener()
        Return Self
    End Method
    

    Method onHealthChange()
    End Method
End Type

Type NullHealthListener_S
    Global jinst:NullHealthListener_S
    Field NULL_HEALTH_LISTENER:NullHealthListener

    Function jc:NullHealthListener_S()
        If jinst = Null Then
            jinst = New NullHealthListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_HEALTH_LISTENER = New NullHealthListener.jinit_NullHealthListener()
    End Method
End Type

