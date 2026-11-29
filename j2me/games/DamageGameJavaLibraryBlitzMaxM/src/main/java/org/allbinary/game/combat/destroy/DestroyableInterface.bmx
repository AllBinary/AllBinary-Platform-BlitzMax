' Generated Code Do Not Modify
' package org.allbinary.game.combat.destroy
' juses NamedInterface Exception

Interface DestroyableInterface Extends NamedInterface
    Method isDestroyed:Int()
End Interface

Type DestroyableInterface_S
    Global jinst:DestroyableInterface_S

    Function jc:DestroyableInterface_S()
        If jinst = Null Then
            jinst = New DestroyableInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

