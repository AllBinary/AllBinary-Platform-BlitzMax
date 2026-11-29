' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses CompositeSound Sound

Type FireworksSound Extends CompositeSound
    

    Method jinit_FireworksSound:FireworksSound()
        Self.jinit_CompositeSound("resource:/wav/fireworks.wav")
        Return Self
    End Method
End Type

Type FireworksSound_S
    Global jinst:FireworksSound_S
    Field soundInterface:Sound

    Function jc:FireworksSound_S()
        If jinst = Null Then
            jinst = New FireworksSound_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.soundInterface = New FireworksSound.jinit_FireworksSound()
    End Method
    

    Function getInstance:Sound()
        Return FireworksSound_S.jc().soundInterface
    End Function
End Type

