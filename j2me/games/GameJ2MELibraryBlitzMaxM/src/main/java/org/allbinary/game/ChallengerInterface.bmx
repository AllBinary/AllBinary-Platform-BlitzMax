' Generated Code Do Not Modify
' package org.allbinary.game
' juses

Interface ChallengerInterface
    Method setWinner(isWinner:Int)
End Interface

Type ChallengerInterface_S
    Global jinst:ChallengerInterface_S

    Function jc:ChallengerInterface_S()
        If jinst = Null Then
            jinst = New ChallengerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

