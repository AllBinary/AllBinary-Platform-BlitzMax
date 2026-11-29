' Generated Code Do Not Modify
' package org.allbinary.debug
' juses NoDebug_ DebugInterface

Type DebugFactory Extends JObject

    Method jinit_DebugFactory:DebugFactory()
        Return Self
    End Method
End Type

Type DebugFactory_S
    Global jinst:DebugFactory_S

    Function jc:DebugFactory_S()
        If jinst = Null Then
            jinst = New DebugFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:DebugInterface()
        Return NoDebug__S.getInstance()
    End Function
End Type

