' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses Player Exception

Interface SoundInterface
    Method getResource:String()
    Method getPlayerP:Player()
    Method init()
End Interface

Type SoundInterface_S
    Global jinst:SoundInterface_S

    Function jc:SoundInterface_S()
        If jinst = Null Then
            jinst = New SoundInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

