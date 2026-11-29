' Generated Code Do Not Modify
' package org.allbinary.graphics.color
' juses CacheableInterface Color JInteger

Type ColorCacheable Extends JObject Implements CacheableInterface
    Field key_ColorCacheable:Object
    Field color_ColorCacheable_t:Color
    

    Method jinit_ColorCacheable:ColorCacheable(key:Object)
        Self.key_ColorCacheable = key
        Self.color_ColorCacheable_t = New Color.jinit_Color((JInteger(key)).intValue())
        Return Self
    End Method
    

    Method getKey:Object()
        Return Self.key_ColorCacheable
    End Method
    

    Method getColor:Color()
        Return Self.color_ColorCacheable_t
    End Method
    

    Method setColor(color_l:Color)
        Self.color_ColorCacheable_t = color_l
    End Method
End Type

Type ColorCacheable_S
    Global jinst:ColorCacheable_S

    Function jc:ColorCacheable_S()
        If jinst = Null Then
            jinst = New ColorCacheable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

