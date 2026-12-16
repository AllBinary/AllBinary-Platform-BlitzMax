' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses InitUpdatePaintable LogUtil Exception CommonStrings Graphics

Type OverlayPaintable Extends InitUpdatePaintable
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OverlayPaintable()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_OverlayPaintable:OverlayPaintable()
        Self.jinit_InitUpdatePaintable()
        Self.jfields_OverlayPaintable()
        Return Self
    End Method
    

    Method update()
        Try
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.UPDATE, e)
        End Try
    End Method
    

    Method paint(graphics_l:Graphics)
    End Method
End Type

Type OverlayPaintable_S
    Global jinst:OverlayPaintable_S

    Function jc:OverlayPaintable_S()
        If jinst = Null Then
            jinst = New OverlayPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

