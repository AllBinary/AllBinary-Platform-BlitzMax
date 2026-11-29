' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.game
' juses JDouble

Interface MeteredGameObjectInterface
    Method getRatios:JDouble[]()
    Method isGood:Int()
    Method isDropping:Int()
End Interface

Type MeteredGameObjectInterface_S
    Global jinst:MeteredGameObjectInterface_S

    Function jc:MeteredGameObjectInterface_S()
        If jinst = Null Then
            jinst = New MeteredGameObjectInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

