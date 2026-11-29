' Generated Code Do Not Modify
' package org.allbinary.android
' juses Canvas MediaPlayer

Type NullAndroidCanvas Extends JObject

    Method jinit_NullAndroidCanvas:NullAndroidCanvas()
        Return Self
    End Method
End Type

Type NullAndroidCanvas_S
    Global jinst:NullAndroidCanvas_S
    Field NULL_CANVAS:Canvas
    Field NULL_MEDIA_PLAYER:MediaPlayer

    Function jc:NullAndroidCanvas_S()
        If jinst = Null Then
            jinst = New NullAndroidCanvas_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_CANVAS = New Canvas.jinit_Canvas()
        Self.NULL_MEDIA_PLAYER = New MediaPlayer.jinit_MediaPlayer()
    End Method
End Type

