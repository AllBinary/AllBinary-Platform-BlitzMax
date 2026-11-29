' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses Canvas Graphics

Type NullDisplayable Extends Canvas
    

    Method jinit_NullDisplayable:NullDisplayable()
        Self.jinit_Canvas()
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
    End Method
End Type

Type NullDisplayable_S
    Global jinst:NullDisplayable_S
    Field SINGLETON:NullDisplayable

    Function jc:NullDisplayable_S()
        If jinst = Null Then
            jinst = New NullDisplayable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New NullDisplayable.jinit_NullDisplayable()
    End Method
    

    Function getInstance:NullDisplayable()
        Return NullDisplayable_S.jc().SINGLETON
    End Function
End Type

