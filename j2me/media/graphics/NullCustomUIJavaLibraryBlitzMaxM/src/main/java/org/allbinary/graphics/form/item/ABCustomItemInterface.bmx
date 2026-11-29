' Generated Code Do Not Modify
' package org.allbinary.graphics.form.item
' juses Graphics

Interface ABCustomItemInterface
    Method getMinimumWidth:Int()
    Method getMinimumHeight:Int()
    Method getLabel:String()
    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
    Method paintUnselected(graphics_l:Graphics, x:Int, y:Int)
End Interface

Type ABCustomItemInterface_S
    Global jinst:ABCustomItemInterface_S

    Function jc:ABCustomItemInterface_S()
        If jinst = Null Then
            jinst = New ABCustomItemInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

