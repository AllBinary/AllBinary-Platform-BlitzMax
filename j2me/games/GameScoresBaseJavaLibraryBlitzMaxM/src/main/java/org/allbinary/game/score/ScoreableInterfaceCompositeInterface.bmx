' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses Scoreable

Interface ScoreableInterfaceCompositeInterface
    Method getScoreableInterface:Scoreable()
End Interface

Type ScoreableInterfaceCompositeInterface_S
    Global jinst:ScoreableInterfaceCompositeInterface_S

    Function jc:ScoreableInterfaceCompositeInterface_S()
        If jinst = Null Then
            jinst = New ScoreableInterfaceCompositeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

