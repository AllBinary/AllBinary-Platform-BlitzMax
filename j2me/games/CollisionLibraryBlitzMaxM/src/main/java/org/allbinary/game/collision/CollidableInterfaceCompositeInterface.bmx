' Generated Code Do Not Modify
' package org.allbinary.game.collision
' juses CollidableBaseBehavior

Interface CollidableInterfaceCompositeInterface
    Method getCollidableInferface:CollidableBaseBehavior()
End Interface

Type CollidableInterfaceCompositeInterface_S
    Global jinst:CollidableInterfaceCompositeInterface_S

    Function jc:CollidableInterfaceCompositeInterface_S()
        If jinst = Null Then
            jinst = New CollidableInterfaceCompositeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

