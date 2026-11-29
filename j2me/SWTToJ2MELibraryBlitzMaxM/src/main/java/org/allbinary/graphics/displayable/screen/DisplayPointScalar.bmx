' Generated Code Do Not Modify
' package org.allbinary.graphics.displayable.screen
' juses GPoint

Type DisplayPointScalar Extends JObject
    

    Method jinit_DisplayPointScalar:DisplayPointScalar()
        Return Self
    End Method
    

    Method processX:Int(value:Int)
        Return value
    End Method
    

    Method processY:Int(value:Int)
        Return value
    End Method
    

    Method process:GPoint(point:GPoint)
        Return point
    End Method
End Type

Type DisplayPointScalar_S
    Global jinst:DisplayPointScalar_S
    Field instance:DisplayPointScalar

    Function jc:DisplayPointScalar_S()
        If jinst = Null Then
            jinst = New DisplayPointScalar_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New DisplayPointScalar.jinit_DisplayPointScalar()
    End Method
    

    Function getInstance:DisplayPointScalar()
        Return DisplayPointScalar_S.jc().instance
    End Function
End Type

