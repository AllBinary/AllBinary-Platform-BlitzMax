' Generated Code Do Not Modify
' package org.allbinary.animation
' juses FixedPoint

Type PGUtil Extends JObject

    Method jinit_PGUtil:PGUtil()
        Return Self
    End Method
    

    Method flattenCubicBezier(x0:Int, y0:Int, x1:Int, y1:Int, x2:Int, y2:Int, x3:Int, y3:Int, outX:Int[], outY:Int[], count:Int[], maxPoints:Int)
        Local fixedPoint_l:FixedPoint = FixedPoint_S.getInstance()
        Local steps:Int = 10
        If 1 Then
            Local i:Int = 1
            #jl1
            While i <= steps
            Local jhaN65888:Int = fixedPoint_l.toFixed(Double(i)); Local t:Int = fixedPoint_l.div(jhaN65888, fixedPoint_l.toFixed(steps))
            Local mt:Int = fixedPoint_l.ONE - t
            Local mt3:Int = fixedPoint_l.mul(fixedPoint_l.mul(mt, mt), mt)
            Local mt2t3:Int = 3 * fixedPoint_l.mul(fixedPoint_l.mul(mt, mt), t)
            Local mtt23:Int = 3 * fixedPoint_l.mul(fixedPoint_l.mul(mt, t), t)
            Local t3:Int = fixedPoint_l.mul(fixedPoint_l.mul(t, t), t)
            Local x:Int = ((fixedPoint_l.mul(mt3, x0) + fixedPoint_l.mul(mt2t3, x1)) + fixedPoint_l.mul(mtt23, x2)) + fixedPoint_l.mul(t3, x3)
            Local y:Int = ((fixedPoint_l.mul(mt3, y0) + fixedPoint_l.mul(mt2t3, y1)) + fixedPoint_l.mul(mtt23, y2)) + fixedPoint_l.mul(t3, y3)
            If count[0] < maxPoints Then
                outX[count[0]] = x
                outY[count[0]] = y
                count[0] :+ 1
            End If
                i :+ 1
            Wend
        End If
    End Method
End Type

Type PGUtil_S
    Global jinst:PGUtil_S
    Field instance:PGUtil

    Function jc:PGUtil_S()
        If jinst = Null Then
            jinst = New PGUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PGUtil.jinit_PGUtil()
    End Method
    

    Function getInstance:PGUtil()
        Return PGUtil_S.jc().instance
    End Function
End Type

