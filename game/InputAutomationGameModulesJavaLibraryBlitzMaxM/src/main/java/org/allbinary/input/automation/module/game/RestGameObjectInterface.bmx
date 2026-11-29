' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.game
' juses

Interface RestGameObjectInterface
    Method isRestNeeded:Int()
    Method isAGoodTimeToRest:Int()
End Interface

Type RestGameObjectInterface_S
    Global jinst:RestGameObjectInterface_S

    Function jc:RestGameObjectInterface_S()
        If jinst = Null Then
            jinst = New RestGameObjectInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

