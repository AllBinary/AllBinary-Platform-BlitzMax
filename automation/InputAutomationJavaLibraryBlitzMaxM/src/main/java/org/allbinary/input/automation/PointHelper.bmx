' Generated Code Do Not Modify
' package org.allbinary.input.automation
' juses PointFactory Point Rectangle

Type PointHelper Extends JObject
    

    Method jinit_PointHelper:PointHelper()
        Return Self
    End Method
End Type

Type PointHelper_S
    Global jinst:PointHelper_S
    Field two:Double

    Function jc:PointHelper_S()
        If jinst = Null Then
            jinst = New PointHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.two = 2.0:Double
    End Method
    

    Function getCenterPoint:Point(rectangle_l:Rectangle)
        Local x:Double = Double(rectangle_l.getX()) + (Double(rectangle_l.getWidth()) / PointHelper_S.jc().two)
        Local y:Double = Double(rectangle_l.getY()) + (Double(rectangle_l.getHeight()) / PointHelper_S.jc().two)
        Return PointFactory_S.getInstance(JR.d2i(x), JR.d2i(y))
    End Function
End Type

