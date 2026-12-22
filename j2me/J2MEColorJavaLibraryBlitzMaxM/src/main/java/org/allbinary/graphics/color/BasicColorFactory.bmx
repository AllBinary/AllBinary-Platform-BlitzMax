' Generated Code Do Not Modify
' package org.allbinary.graphics.color
' juses BasicColor BasicColorUtil StringUtil

Type BasicColorFactory Extends JObject
    Field NULL_COLOR:BasicColor
    Field TAN:BasicColor
    Field SKIN_PINK:BasicColor
    Field RED:BasicColor
    Field LIGHT_RED:BasicColor
    Field DARK_GREEN:BasicColor
    Field GREEN:BasicColor
    Field LIGHT_GREEN:BasicColor
    Field PURPLE:BasicColor
    Field BLUE:BasicColor
    Field LIGHT_BLUE:BasicColor
    Field VERY_LIGHT_BLUE:BasicColor
    Field PUCE:BasicColor
    Field AQUA:BasicColor
    Field YELLOW:BasicColor
    Field PINK:BasicColor
    Field BLACK:BasicColor
    Field GREY:BasicColor
    Field LIGHT_GREY:BasicColor
    Field DARK_GREY:BasicColor
    Field ORANGE:BasicColor
    Field BROWN:BasicColor
    Field WHITE:BasicColor
    Field TRANSPARENT_COLOR:BasicColor
    Field TRANSPARENT_GREY:BasicColor
    Field TRANSPARENT_BLACK:BasicColor
    Field TRANSPARENT_RED:BasicColor
    Field CLEAR_COLOR:BasicColor
    Field BORDER_COLOR:BasicColor

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicColorFactory()
        Self.NULL_COLOR = Self.createInstanceARGB(255, 255, 255, 255, "null color")
        Self.TAN = Self.createInstance($E9D8B5)
        Self.SKIN_PINK = Self.createInstance($FDCECE)
        Self.RED = Self.createInstanceAN(BasicColorUtil_S.getInstance().ALPHA, $FF0000, "red")
        Self.LIGHT_RED = Self.createInstanceAN(BasicColorUtil_S.getInstance().ALPHA, $FFA0A0, "light red")
        Self.DARK_GREEN = Self.createInstance($00FF00)
        Self.GREEN = Self.createInstanceAN(BasicColorUtil_S.getInstance().ALPHA, $00DD00, "green")
        Self.LIGHT_GREEN = Self.createInstance($007700)
        Self.PURPLE = Self.createInstanceAN(BasicColorUtil_S.getInstance().ALPHA, $400040, "purple")
        Self.BLUE = Self.createInstanceAN(BasicColorUtil_S.getInstance().ALPHA, $0000FF, "blue")
        Self.LIGHT_BLUE = Self.createInstance($00aaff)
        Self.VERY_LIGHT_BLUE = Self.createInstance($000033)
        Self.PUCE = Self.createInstance($FF00AA)
        Self.AQUA = Self.createInstance($00FFFF)
        Self.YELLOW = Self.createInstanceAN(BasicColorUtil_S.getInstance().ALPHA, $FFFF00, "yellow")
        Self.PINK = Self.createInstance($FF00FF)
        Self.BLACK = Self.createInstanceAN(BasicColorUtil_S.getInstance().ALPHA, $000000, "black")
        Self.GREY = Self.createInstanceAN(BasicColorUtil_S.getInstance().ALPHA, $AAAAAA, "grey")
        Self.LIGHT_GREY = Self.createInstance($C0C0C0)
        Self.DARK_GREY = Self.createInstance($404040)
        Self.ORANGE = Self.createInstance($e07718)
        Self.BROWN = Self.createInstance($956B00)
        Self.WHITE = Self.createInstance($FFFFFF)
        Self.TRANSPARENT_COLOR = Self.createInstanceAN($00000000, $000000, StringUtil_S.getInstance().EMPTY_STRING)
        Self.TRANSPARENT_GREY = Self.createInstanceAN($52000000, $ECECEC, StringUtil_S.getInstance().EMPTY_STRING)
        Self.TRANSPARENT_BLACK = Self.createInstanceAN($52000000, $000000, StringUtil_S.getInstance().EMPTY_STRING)
        Self.TRANSPARENT_RED = Self.createInstanceAN($52000000, $FF0000, StringUtil_S.getInstance().EMPTY_STRING)
        Self.CLEAR_COLOR = Self.BLACK
        Self.BORDER_COLOR = Self.WHITE
    End Method

    Method jinit_BasicColorFactory:BasicColorFactory()
        Self.jfields_BasicColorFactory()
        Return Self
    End Method
    

    Method createInstance:BasicColor(value:Int)
        Local jhaN66576:Int = BasicColorUtil_S.getInstance().ALPHA; Return New BasicColor.jinit_BasicColor(jhaN66576, value, StringUtil_S.getInstance().EMPTY_STRING)
    End Method
    

    Method createInstanceA:BasicColor(alphaValue:Int, value:Int)
        Return New BasicColor.jinit_BasicColor(alphaValue, value, StringUtil_S.getInstance().EMPTY_STRING)
    End Method
    

    Method createInstanceAN:BasicColor(alphaValue:Int, value:Int, name:String)
        Return New BasicColor.jinit_BasicColor(alphaValue, value, name)
    End Method
    

    Method createInstanceARGB:BasicColor(alphaValue:Int, r:Int, g:Int, b:Int, name:String)
        Local ALPHA_MASK:Int = $FF000000
        Return New BasicColor.jinit_BasicColor(alphaValue, ((((alphaValue Shl 24) & ALPHA_MASK) + ((r Shl 16) & $00FF0000)) + ((g Shl 8) & $0000FF00)) + (b & $000000FF), StringUtil_S.getInstance().EMPTY_STRING)
    End Method
End Type

Type BasicColorFactory_S
    Global jinst:BasicColorFactory_S
    Field instance:BasicColorFactory

    Function jc:BasicColorFactory_S()
        If jinst = Null Then
            jinst = New BasicColorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BasicColorFactory.jinit_BasicColorFactory()
    End Method
    

    Function getInstance:BasicColorFactory()
        Return BasicColorFactory_S.jc().instance
    End Function
End Type

