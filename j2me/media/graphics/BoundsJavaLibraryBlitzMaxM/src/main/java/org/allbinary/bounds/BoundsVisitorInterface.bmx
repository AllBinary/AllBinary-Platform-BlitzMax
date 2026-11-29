' Generated Code Do Not Modify
' package org.allbinary.bounds
' juses

Interface BoundsVisitorInterface
    Method getX:Int()
    Method getY:Int()
    Method maxX()
    Method maxY()
    Method minX()
    Method minY()
End Interface

Type BoundsVisitorInterface_S
    Global jinst:BoundsVisitorInterface_S

    Function jc:BoundsVisitorInterface_S()
        If jinst = Null Then
            jinst = New BoundsVisitorInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

