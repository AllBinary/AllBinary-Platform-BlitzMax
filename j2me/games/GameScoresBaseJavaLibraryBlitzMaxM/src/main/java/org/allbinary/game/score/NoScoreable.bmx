' Generated Code Do Not Modify
' package org.allbinary.game.score
' juses Scoreable

Type NoScoreable Extends Scoreable
    

    Method jinit_NoScoreable:NoScoreable()
        Self.jinit_Scoreable(0)
        Return Self
    End Method
    

    Method addPoints(points:Int)
    End Method
    

    Method removePoints(points:Int)
    End Method
End Type

Type NoScoreable_S
    Global jinst:NoScoreable_S
    Field SINGLETON:NoScoreable

    Function jc:NoScoreable_S()
        If jinst = Null Then
            jinst = New NoScoreable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New NoScoreable.jinit_NoScoreable()
    End Method
    

    Function getInstance:NoScoreable()
        Return NoScoreable_S.jc().SINGLETON
    End Function
End Type

