' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses GPoint

Type PointFactory Extends JObject
    Field ZERO_ZERO:GPoint

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PointFactory()
        Self.ZERO_ZERO = Self.createXYZ(0, 0, 0)
    End Method
    

    Method init()
    End Method
    

    Method jinit_PointFactory:PointFactory()
        Self.jfields_PointFactory()
        Return Self
    End Method
    

    Method createXY:GPoint(x:Int, y:Int)
        Return New GPoint.jinit_GPoint(x, y, 0)
    End Method
    

    Method createXYZ:GPoint(x:Int, y:Int, z:Int)
        Return New GPoint.jinit_GPoint(x, y, z)
    End Method
End Type

Type PointFactory_S
    Global jinst:PointFactory_S
    Field instance:PointFactory

    Function jc:PointFactory_S()
        If jinst = Null Then
            jinst = New PointFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PointFactory.jinit_PointFactory()
    End Method
    

    Function getInstance:PointFactory()
        Return PointFactory_S.jc().instance
    End Function
End Type

