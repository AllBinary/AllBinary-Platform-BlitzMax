' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.tools
' juses PointsInterface

Interface PointsCompositeInterface
    Method getPointsInterface:PointsInterface()
End Interface

Type PointsCompositeInterface_S
    Global jinst:PointsCompositeInterface_S

    Function jc:PointsCompositeInterface_S()
        If jinst = Null Then
            jinst = New PointsCompositeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

