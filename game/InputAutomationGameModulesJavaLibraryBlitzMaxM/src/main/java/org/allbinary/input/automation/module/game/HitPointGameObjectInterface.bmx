' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.game
' juses MeteredGameObjectInterface

Interface HitPointGameObjectInterface Extends MeteredGameObjectInterface
    Method isMoreThan:Int(aFloat:Float)
    Method isCloseDeath:Int()
    Method isDamaged:Int()
End Interface

Type HitPointGameObjectInterface_S
    Global jinst:HitPointGameObjectInterface_S

    Function jc:HitPointGameObjectInterface_S()
        If jinst = Null Then
            jinst = New HitPointGameObjectInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

