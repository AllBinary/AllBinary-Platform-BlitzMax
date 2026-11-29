' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses CompositeSound Sound

Type WorkSound Extends CompositeSound
    

    Method jinit_WorkSound:WorkSound()
        Self.jinit_CompositeSound("resource:/wav/work.wav")
        Return Self
    End Method
End Type

Type WorkSound_S
    Global jinst:WorkSound_S
    Field soundInterface:Sound

    Function jc:WorkSound_S()
        If jinst = Null Then
            jinst = New WorkSound_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.soundInterface = New WorkSound.jinit_WorkSound()
    End Method
    

    Function getInstance:Sound()
        Return WorkSound_S.jc().soundInterface
    End Function
End Type

