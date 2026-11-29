' Generated Code Do Not Modify
' package org.allbinary.graphics.font
' juses Font Graphics

Type MyFontProcessor Extends JObject

    Method jinit_MyFontProcessor:MyFontProcessor()
        Return Self
    End Method
    

    Method process(graphics_l:Graphics)
    End Method
End Type

Type MyFontProcessor_S
    Global jinst:MyFontProcessor_S
    Field instance:MyFontProcessor

    Function jc:MyFontProcessor_S()
        If jinst = Null Then
            jinst = New MyFontProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New MyFontProcessor.jinit_MyFontProcessor()
    End Method
    

    Function defaultCharWidth:Int(font_l:Font)
        Return font_l.charWidth(Asc("C"))
    End Function
    

    Function defaultStringWidth:Int(font_l:Font, size:Int)
        Return (MyFontProcessor_S.defaultCharWidth(font_l) * size)
    End Function
    

    Function getInstance:MyFontProcessor()
        Return MyFontProcessor_S.jc().instance
    End Function
End Type

