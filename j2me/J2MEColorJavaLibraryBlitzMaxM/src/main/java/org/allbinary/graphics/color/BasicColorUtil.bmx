' Generated Code Do Not Modify
' package org.allbinary.graphics.color
' juses BasicColor

Type BasicColorUtil Extends JObject
    Field ZERO_ARRAY:BasicColor[]
    Field ALPHA:Int
    Field isAlpha:Int
    Field ffOpaque:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicColorUtil()
        Self.ZERO_ARRAY = New BasicColor[0]
        Self.ALPHA = $FF000000
        Self.isAlpha = True
        Self.ffOpaque = True
    End Method

    Method jinit_BasicColorUtil:BasicColorUtil()
        Self.jfields_BasicColorUtil()
        Return Self
    End Method
    

    Method getRGB:Int(red:Int, green:Int, blue:Int)
        Local value:Int = 0
        If Self.isAlpha Then
            If Self.ffOpaque Then
                value = Self.ALPHA
            End If
        End If
        value = (red Shl 16) | value
        value = (green Shl 8) | value
        value = blue | value
        Return value
    End Method
    

    Method getARGB:Int(alphaValue:Int, r:Int, g:Int, b:Int)
        Return (((((alphaValue Shl 24) & Self.ALPHA) + ((r Shl 16) & $00FF0000)) + ((g Shl 8) & $0000FF00)) + (b & $000000FF))
    End Method
    

    Method get:Int(alphaValue:Int, color:Int)
        Return (((alphaValue Shl 24) & Self.ALPHA) + color)
    End Method
    

    Method invert:Int(color:Int)
        Return (($FFFFFF - color) | Self.ALPHA)
    End Method
End Type

Type BasicColorUtil_S
    Global jinst:BasicColorUtil_S
    Field instance:BasicColorUtil

    Function jc:BasicColorUtil_S()
        If jinst = Null Then
            jinst = New BasicColorUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BasicColorUtil.jinit_BasicColorUtil()
    End Method
    

    Function getInstance:BasicColorUtil()
        Return BasicColorUtil_S.jc().instance
    End Function
End Type

