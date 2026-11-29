' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses DemoPaintableInterface

Type NullDemoPaintable Extends JObject Implements DemoPaintableInterface

    Method jinit_NullDemoPaintable:NullDemoPaintable()
        Return Self
    End Method
    

    Method showGamePaintable()
    End Method
End Type

Type NullDemoPaintable_S
    Global jinst:NullDemoPaintable_S
    Field NULL_DEMO_PAINTABLE:NullDemoPaintable

    Function jc:NullDemoPaintable_S()
        If jinst = Null Then
            jinst = New NullDemoPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_DEMO_PAINTABLE = New NullDemoPaintable.jinit_NullDemoPaintable()
    End Method
End Type

