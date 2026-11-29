' Generated Code Do Not Modify
' package org.allbinary.game.collision
' juses CollisionProcessor AllBinaryLayer

Type CollisionThreedProcessor Extends CollisionProcessor

    Method jinit_CollisionThreedProcessor:CollisionThreedProcessor()
        Self.jinit_CollisionProcessor()
        Return Self
    End Method
    

    Method isCollision:Int(myLayer:AllBinaryLayer, myLayer2:AllBinaryLayer)
        If (((((myLayer2.getXP() >= myLayer.getX2()) Or (myLayer2.getYP() >= myLayer.getY2())) Or (myLayer2.getX2() <= myLayer.getXP())) Or (myLayer2.getY2() <= myLayer.getYP())) Or (myLayer2.getZP() < myLayer.getZ2())) Or (myLayer2.getZ2() > myLayer.getZP()) Then
            Return False
        Else
            Return True
        End If
        Return False
    End Method
End Type

Type CollisionThreedProcessor_S
    Global jinst:CollisionThreedProcessor_S

    Function jc:CollisionThreedProcessor_S()
        If jinst = Null Then
            jinst = New CollisionThreedProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

