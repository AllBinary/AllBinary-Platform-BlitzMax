' Generated Code Do Not Modify
' package org.allbinary.debug
' juses

Interface DebugInterface
    Method start()
    Method stop()
    Method getStartTime:Long()
    Method getMaxTime:Long()
    Method isRunning:Int()
End Interface

Type DebugInterface_S
    Global jinst:DebugInterface_S

    Function jc:DebugInterface_S()
        If jinst = Null Then
            jinst = New DebugInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

