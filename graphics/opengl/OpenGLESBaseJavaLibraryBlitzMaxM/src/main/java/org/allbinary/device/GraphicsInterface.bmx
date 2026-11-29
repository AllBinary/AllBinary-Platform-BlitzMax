' Generated Code Do Not Modify
' package org.allbinary.device
' juses Font FontDebugBase

Interface GraphicsInterface
    Method setFontDebug(font_l:Font, fontDebug:FontDebugBase)
End Interface

Type GraphicsInterface_S
    Global jinst:GraphicsInterface_S

    Function jc:GraphicsInterface_S()
        If jinst = Null Then
            jinst = New GraphicsInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

