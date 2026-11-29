' Generated Code Do Not Modify
' package org.allbinary.graphics.font
' juses Font Graphics

Type FontDebugFactory Extends JObject

    Method jinit_FontDebugFactory:FontDebugFactory()
        Return Self
    End Method
    

    Method setFont(font_l:Font, graphics_l:Graphics)
        graphics_l.setFont(font_l)
    End Method
End Type

Type FontDebugFactory_S
    Global jinst:FontDebugFactory_S
    Field instance:FontDebugFactory

    Function jc:FontDebugFactory_S()
        If jinst = Null Then
            jinst = New FontDebugFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New FontDebugFactory.jinit_FontDebugFactory()
    End Method
    

    Function getInstance:FontDebugFactory()
        Return FontDebugFactory_S.jc().instance
    End Function
End Type

