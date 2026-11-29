' Generated Code Do Not Modify
' package org.allbinary.game.ag.life
' juses

Interface LifeInterface
    Method get:Int()
    Method set(lives:Int)
    Method reset()
    Method add(lives:Int)
    Method deaths(lives:Int)
    Method getMaxlives:Int()
    Method isAlive:Int()
End Interface

Type LifeInterface_S
    Global jinst:LifeInterface_S

    Function jc:LifeInterface_S()
        If jinst = Null Then
            jinst = New LifeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

