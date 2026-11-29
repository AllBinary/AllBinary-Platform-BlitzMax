' Generated Code Do Not Modify
' package org.allbinary.graphics.j2me.workarea.tools
' juses VectorRotationGenerator AngleFactory BasicArrayList JDouble GPoint Exception

Type PointsUtil Extends JObject

    Method jinit_PointsUtil:PointsUtil()
        Return Self
    End Method
    

    Method doTransforms:BasicArrayList(pointVector:BasicArrayList, angle:JDouble, fulcrumPoint:GPoint)
        Return VectorRotationGenerator_S.getInstance().getListAtAngle(fulcrumPoint.getX(), fulcrumPoint.getY(), pointVector, AngleFactory_S.getInstance().getAt(angle.intValue()))
    End Method
End Type

Type PointsUtil_S
    Global jinst:PointsUtil_S
    Field instance:PointsUtil

    Function jc:PointsUtil_S()
        If jinst = Null Then
            jinst = New PointsUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PointsUtil.jinit_PointsUtil()
    End Method
    

    Function getInstance:PointsUtil()
        Return PointsUtil_S.jc().instance
    End Function
End Type

