' Generated Code Do Not Modify
' package org.allbinary.ag.weapon.media.audio
' juses CompositeSound Sound

Type ExplosionBasicSound Extends CompositeSound
    

    Method jinit_ExplosionBasicSound:ExplosionBasicSound()
        Self.jinit_CompositeSound("resource:/wav/explosion.wav")
        Return Self
    End Method
End Type

Type ExplosionBasicSound_S
    Global jinst:ExplosionBasicSound_S
    Field soundInterface:Sound

    Function jc:ExplosionBasicSound_S()
        If jinst = Null Then
            jinst = New ExplosionBasicSound_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.soundInterface = New ExplosionBasicSound.jinit_ExplosionBasicSound()
    End Method
    

    Function getInstance:Sound()
        Return ExplosionBasicSound_S.jc().soundInterface
    End Function
End Type

