' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.pickup.health
' juses AllBinaryLayer HealthVisitorInterface StringUtil Rectangle PointFactory ViewPosition Exception Graphics HealthInterface

Type HealLayer Extends AllBinaryLayer Implements HealthVisitorInterface
    

    Method jinit_HealLayer:HealLayer()
        Self.jinit_AllBinaryLayer(StringUtil_S.getInstance().EMPTY_STRING, New Rectangle.jinit_Rectangle(PointFactory_S.getInstance().ZERO_ZERO, 0, 0), ViewPosition_S.getInstanceD())
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
    End Method
    

    Method visit(healthInterface_l:HealthInterface)
        If healthInterface_l.isAlive() Then
            healthInterface_l.healMax()
        Else
            Self.logUtil_t.putF("Heal attempt on dead: Does not currently occur", Self, "visit")
        End If
    End Method
End Type

Type HealLayer_S
    Global jinst:HealLayer_S

    Function jc:HealLayer_S()
        If jinst = Null Then
            jinst = New HealLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

