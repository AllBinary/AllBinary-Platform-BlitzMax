' Generated Code Do Not Modify
' package org.allbinary.debug
' juses DebugInterface

Type NoDebug Extends JObject Implements DebugInterface

    Method jinit_NoDebug:NoDebug()
        Return Self
    End Method
    

    Method start()
    End Method
    

    Method stop()
    End Method
    

    Method getMaxTime:Long()
        Return 10000:Long
    End Method
    

    Method getStartTime:Long()
        Return 0:Long
    End Method
    

    Method isRunning:Int()
        Return False
    End Method
End Type

Type NoDebug_S
    Global jinst:NoDebug_S
    Field SINGLETON:DebugInterface

    Function jc:NoDebug_S()
        If jinst = Null Then
            jinst = New NoDebug_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New NoDebug_.jinit_NoDebug_()
    End Method
    

    Function getInstance:DebugInterface()
        Return NoDebug__S.jc().SINGLETON
    End Function
End Type

