' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses GPoint PointFactory

Type Line Extends JObject
    Field p1_Line:GPoint
    Field p2_Line:GPoint
    Field deltaX_Line:Double
    Field deltaY_Line:Double
    

    Method jinit_Line:Line(p1:GPoint, p2:GPoint)
        Self.p1_Line = PointFactory_S.getInstance().ZERO_ZERO
        Self.p2_Line = Self.p1_Line
        Self.setP1(p1)
        Self.setP2(p2)
        Return Self
    End Method
    

    Method getGradient:Double()
        Return (Self.getDeltaY() / Self.getDeltaX())
    End Method
    

    Method update()
        Self.deltaX_Line = Double(Self.getP1().getX()) - Double(Self.getP2().getX())
        Self.deltaY_Line = Double(Self.getP1().getY()) - Double(Self.getP2().getY())
    End Method
    

    Method getDeltaX:Double()
        Return Self.deltaX_Line
    End Method
    

    Method getDeltaY:Double()
        Return Self.deltaY_Line
    End Method
    

    Method getP1:GPoint()
        Return Self.p1_Line
    End Method
    

    Method getP2:GPoint()
        Return Self.p2_Line
    End Method
    

    Method setP1(p1:GPoint)
        Self.p1_Line = p1
        Self.update()
    End Method
    

    Method setP2(p2:GPoint)
        Self.p2_Line = p2
        Self.update()
    End Method
End Type

Type Line_S
    Global jinst:Line_S

    Function jc:Line_S()
        If jinst = Null Then
            jinst = New Line_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

