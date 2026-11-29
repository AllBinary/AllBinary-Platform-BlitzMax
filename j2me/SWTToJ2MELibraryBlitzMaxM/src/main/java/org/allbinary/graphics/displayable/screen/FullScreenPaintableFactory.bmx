' Generated Code Do Not Modify
' package org.allbinary.graphics.displayable.screen
' juses FullScreenPaintable Paintable

Type FullScreenPaintableFactory Extends JObject
    Field paintable_t:Paintable

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FullScreenPaintableFactory()
        Self.paintable_t = FullScreenPaintable_S.getInstance()
    End Method

    Method jinit_FullScreenPaintableFactory:FullScreenPaintableFactory()
        Self.jfields_FullScreenPaintableFactory()
        Return Self
    End Method
End Type

Type FullScreenPaintableFactory_S
    Global jinst:FullScreenPaintableFactory_S
    Field instance:FullScreenPaintableFactory

    Function jc:FullScreenPaintableFactory_S()
        If jinst = Null Then
            jinst = New FullScreenPaintableFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New FullScreenPaintableFactory.jinit_FullScreenPaintableFactory()
    End Method
    

    Function getInstance:FullScreenPaintableFactory()
        Return FullScreenPaintableFactory_S.jc().instance
    End Function
End Type

