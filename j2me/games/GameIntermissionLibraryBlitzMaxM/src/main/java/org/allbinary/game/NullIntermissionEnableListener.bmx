' Generated Code Do Not Modify
' package org.allbinary.game
' juses IntermissionEnableListenerInterface

Type NullIntermissionEnableListener Extends JObject Implements IntermissionEnableListenerInterface
    

    Method jinit_NullIntermissionEnableListener:NullIntermissionEnableListener()
        Return Self
    End Method
    

    Method notifyIntermission(enable:Int)
    End Method
End Type

Type NullIntermissionEnableListener_S
    Global jinst:NullIntermissionEnableListener_S
    Field SINGLETON:IntermissionEnableListenerInterface

    Function jc:NullIntermissionEnableListener_S()
        If jinst = Null Then
            jinst = New NullIntermissionEnableListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New NullIntermissionEnableListener.jinit_NullIntermissionEnableListener()
    End Method
    

    Function getInstance:IntermissionEnableListenerInterface()
        Return NullIntermissionEnableListener_S.jc().SINGLETON
    End Function
End Type

