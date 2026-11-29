' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses CompositeSound Sound

Type AttackSound Extends CompositeSound
    

    Method jinit_AttackSound:AttackSound()
        Self.jinit_CompositeSound("resource:/wav/attack.wav")
        Return Self
    End Method
End Type

Type AttackSound_S
    Global jinst:AttackSound_S
    Field soundInterface:Sound

    Function jc:AttackSound_S()
        If jinst = Null Then
            jinst = New AttackSound_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.soundInterface = New AttackSound.jinit_AttackSound()
    End Method
    

    Function getInstance:Sound()
        Return AttackSound_S.jc().soundInterface
    End Function
End Type

