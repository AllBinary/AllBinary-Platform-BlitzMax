' Generated Code Do Not Modify
' package org.allbinary.graphics.paint
' juses PaintableInterface BasicColor Graphics

Type Paintable Extends JObject Implements PaintableInterface

    Method jinit_Paintable:Paintable()
        Return Self
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
    End Method
    

    Method paint(graphics_l:Graphics)
    End Method
    

    Method paintThreed(graphics_l:Graphics)
    End Method
End Type

Type Paintable_S
    Global jinst:Paintable_S

    Function jc:Paintable_S()
        If jinst = Null Then
            jinst = New Paintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

