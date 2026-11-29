' Generated Code Do Not Modify
' package org.allbinary.game.ag.life
' juses LifeInterface RuntimeException Exception

Type Life Extends JObject Implements LifeInterface
    Field lives_Life:Int
    Field startLives_Life:Int
    Field maxlives_Life:Int
    

    Method jinit_Life:Life(lives:Int, maxlives:Int)
        Self.maxlives_Life = maxlives
        If lives > Self.maxlives_Life Then
            Throw New Exception.jinit_Exception("To Many Lives")
        End If
        Self.lives_Life = lives
        Self.startLives_Life = lives
        Return Self
    End Method
    

    Method get:Int()
        Return Self.lives_Life
    End Method
    

    Method set(lives:Int)
        Self.lives_Life = lives
    End Method
    

    Method reset()
        Self.lives_Life = Self.startLives_Life
    End Method
    

    Method add(lives:Int)
        If (Not Self.reachedLimit()) Then
            If (Self.lives_Life + lives) <= Self.getMaxlives() Then
                Self.lives_Life = JR.toShort(Int((Self.lives_Life + lives)))
            Else
                Self.lives_Life = Self.getMaxlives()
            End If
        End If
    End Method
    

    Method isAlive:Int()
        If Self.lives_Life <= 0 Then
            Return False
        Else
            Return True
        End If
        Return False
    End Method
    

    Method getMaxlives:Int()
        Return Self.maxlives_Life
    End Method
    

    Method reachedLimit:Int()
        If (Self.lives_Life > Self.maxlives_Life) Or (Self.lives_Life < 0) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method deaths(lives:Int)
        If (Not Self.reachedLimit()) Then
            If (Self.lives_Life - lives) >= 0 Then
                Self.lives_Life = JR.toShort(Int((Self.lives_Life - lives)))
            Else
                Self.lives_Life = 0
            End If
        End If
    End Method
    

    Method getStartLives:Int()
        Return Self.startLives_Life
    End Method
    

    Method setStartLives(startLives:Int)
        Self.startLives_Life = startLives
    End Method
End Type

Type Life_S
    Global jinst:Life_S
    Field NO_LIFE:Life

    Function jc:Life_S()
        If jinst = Null Then
            jinst = New Life_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NO_LIFE = Life_S.createLife()
    End Method
    

    Function createLife:Life()
        Try
            Return New Life.jinit_Life(JR.toShort(Int(0)), JR.toShort(Int(0)))
        Catch e:Exception
            Throw New RuntimeException.jinit_RuntimeException()
        End Try
        Return Null
    End Function
End Type

