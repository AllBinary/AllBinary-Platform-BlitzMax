' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses

Interface DemoPaintableInterface
    Method showGamePaintable()
End Interface

Type DemoPaintableInterface_S
    Global jinst:DemoPaintableInterface_S

    Function jc:DemoPaintableInterface_S()
        If jinst = Null Then
            jinst = New DemoPaintableInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

