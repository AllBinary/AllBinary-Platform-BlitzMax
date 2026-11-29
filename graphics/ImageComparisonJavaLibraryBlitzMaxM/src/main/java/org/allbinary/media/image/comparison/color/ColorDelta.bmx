' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison.color
' juses CacheableInterface StringMaker JInteger CommonSeps StringUtil

Type ColorDelta Extends JObject Implements CacheableInterface
    Field rgb1_ColorDelta:Int
    Field rgb2_ColorDelta:Int
    Field key_ColorDelta:Object
    

    Method jinit_ColorDelta:ColorDelta(rgb1:Int, rgb2:Int)
        Self.setRgb1(rgb1)
        Self.setRgb2(rgb2)
        Self.key_ColorDelta = ColorDelta_S.getKey(rgb1, rgb2)
        Return Self
    End Method
    

    Method getKey:Object()
        Return Self.key_ColorDelta
    End Method
    

    Method getRgb1:Int()
        Return Self.rgb1_ColorDelta
    End Method
    

    Method setRgb1(rgb1:Int)
        Self.rgb1_ColorDelta = rgb1
    End Method
    

    Method getRgb2:Int()
        Return Self.rgb2_ColorDelta
    End Method
    

    Method setRgb2(rgb2:Int)
        Self.rgb2_ColorDelta = rgb2
    End Method
    

    Method toString:String()
        Return New StringMaker.jinit_StringMaker().append("ColorDelta: ").append(StringUtil_S.getInstance().toString(Self.getKey())).append(" RGB1: ").appendint(Self.getRgb1()).append(" RGB2: ").appendint(Self.getRgb2()).toString()
    End Method
End Type

Type ColorDelta_S
    Global jinst:ColorDelta_S

    Function jc:ColorDelta_S()
        If jinst = Null Then
            jinst = New ColorDelta_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getKey:Object(rgb1:Int, rgb2:Int)
        Return New StringMaker.jinit_StringMaker().append(JInteger_S.toString(rgb1)).append(CommonSeps_S.getInstance().UNDERSCORE).append(JInteger_S.toString(rgb2)).toString()
    End Function
End Type

