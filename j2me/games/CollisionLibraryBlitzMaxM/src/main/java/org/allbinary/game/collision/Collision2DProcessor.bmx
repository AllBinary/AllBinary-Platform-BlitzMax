' Generated Code Do Not Modify
' package org.allbinary.game.collision
' juses CollisionProcessor AllBinaryLayer

Type Collision2DProcessor Extends CollisionProcessor

    Method jinit_Collision2DProcessor:Collision2DProcessor()
        Self.jinit_CollisionProcessor()
        Return Self
    End Method
    

    Method isCollision:Int(myLayer:AllBinaryLayer, myLayer2:AllBinaryLayer)
        If (((myLayer2.getXP() >= myLayer.getX2()) Or (myLayer2.getYP() >= myLayer.getY2())) Or (myLayer2.getX2() <= myLayer.getXP())) Or (myLayer2.getY2() <= myLayer.getYP()) Then
            Return False
        Else
            Return True
        End If
        Return False
    End Method
End Type

Type Collision2DProcessor_S
    Global jinst:Collision2DProcessor_S

    Function jc:Collision2DProcessor_S()
        If jinst = Null Then
            jinst = New Collision2DProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

