' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses ScoreableInterface SmallIntegerSingletonFactory JInteger

Type Scoreable Extends JObject Implements ScoreableInterface
    Field points_Scoreable:Int
    

    Method jinit_Scoreable:Scoreable(points:Int)
        Self.points_Scoreable = points
        Return Self
    End Method
    

    Method addPoints(points:Int)
        Self.points_Scoreable :+ points
    End Method
    

    Method removePoints(points:Int)
        Self.points_Scoreable :- points
    End Method
    

    Method setPoints(points:Int)
        Self.points_Scoreable = points
    End Method
    

    Method getPoints:Int()
        Return Self.points_Scoreable
    End Method
End Type

Type Scoreable_S
    Global jinst:Scoreable_S
    Field ID:JInteger

    Function jc:Scoreable_S()
        If jinst = Null Then
            jinst = New Scoreable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.ID = SmallIntegerSingletonFactory_S.getInstance().getAt(3)
    End Method
End Type

