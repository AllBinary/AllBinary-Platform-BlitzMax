' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses

Interface ScoreableInterface
    Method getPoints:Int()
    Method addPoints(points:Int)
    Method removePoints(points:Int)
End Interface

Type ScoreableInterface_S
    Global jinst:ScoreableInterface_S

    Function jc:ScoreableInterface_S()
        If jinst = Null Then
            jinst = New ScoreableInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

