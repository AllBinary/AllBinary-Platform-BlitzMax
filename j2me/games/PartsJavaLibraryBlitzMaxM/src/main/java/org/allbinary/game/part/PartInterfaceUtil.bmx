' Generated Code Do Not Modify
' package org.allbinary.game.part
' juses PartInterface

Type PartInterfaceUtil Extends JObject

    Method jinit_PartInterfaceUtil:PartInterfaceUtil()
        Return Self
    End Method
End Type

Type PartInterfaceUtil_S
    Global jinst:PartInterfaceUtil_S
    Field SINGLETON:PartInterface[]

    Function jc:PartInterfaceUtil_S()
        If jinst = Null Then
            jinst = New PartInterfaceUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New PartInterface[0]
    End Method
    

    Function getZeroArray:PartInterface[]()
        Return PartInterfaceUtil_S.jc().SINGLETON
    End Function
End Type

