' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.tools
' juses BasicArrayList

Interface PointsInterface
    Method getPoints:BasicArrayList()
    Method addPoints(vector:BasicArrayList)
End Interface

Type PointsInterface_S
    Global jinst:PointsInterface_S

    Function jc:PointsInterface_S()
        If jinst = Null Then
            jinst = New PointsInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

