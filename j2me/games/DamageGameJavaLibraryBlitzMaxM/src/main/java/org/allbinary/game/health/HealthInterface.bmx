' Generated Code Do Not Modify
' package org.allbinary.game.health
' juses HealthListenerInterface

Interface HealthInterface
    Method isAlive:Int()
    Method damage(ahealth:Int)
    Method heal(ahealth:Int)
    Method healMax()
    Method getMaxHealth:Int()
    Method setMaxHealth(maxHealth:Int)
    Method getHealth:Int()
    Method addListener(healthListenerInterface_l:HealthListenerInterface)
End Interface

Type HealthInterface_S
    Global jinst:HealthInterface_S

    Function jc:HealthInterface_S()
        If jinst = Null Then
            jinst = New HealthInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

