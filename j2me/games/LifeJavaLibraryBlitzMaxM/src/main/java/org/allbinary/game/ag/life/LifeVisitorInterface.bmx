' Generated Code Do Not Modify
' package org.allbinary.game.ag.life
' juses Life

Interface LifeVisitorInterface
    Method visit(lifeInterface:Life)
End Interface

Type LifeVisitorInterface_S
    Global jinst:LifeVisitorInterface_S

    Function jc:LifeVisitorInterface_S()
        If jinst = Null Then
            jinst = New LifeVisitorInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

