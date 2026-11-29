' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses Canvas GameStatisticsFactory BaseGameStatistics Graphics

Type NullDisplayable Extends Canvas
    Field baseGameStatistics_NullDisplayable_t:BaseGameStatistics

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NullDisplayable()
        Self.baseGameStatistics_NullDisplayable_t = GameStatisticsFactory_S.getInstance()
    End Method
    

    Method jinit_NullDisplayable:NullDisplayable()
        Self.jinit_Canvas()
        Self.jfields_NullDisplayable()
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.baseGameStatistics_NullDisplayable_t.nextRefresh()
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

