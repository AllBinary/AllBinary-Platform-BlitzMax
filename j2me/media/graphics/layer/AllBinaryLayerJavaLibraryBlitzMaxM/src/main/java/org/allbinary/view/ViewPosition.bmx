' Generated Code Do Not Modify
' package org.allbinary.view
' juses ViewPositionBase AllBinaryLayer

Type ViewPosition Extends ViewPositionBase
    Field allbinaryLayer_ViewPosition_t:AllBinaryLayer

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ViewPosition()
        Self.allbinaryLayer_ViewPosition_t = AllBinaryLayer_S.jc().NULL_ALLBINARY_LAYER
    End Method
    

    Method jinit_ViewPosition:ViewPosition(x:Int, y:Int, z:Int)
        Self.jinit_ViewPositionBase(x, y, z)
        Self.jfields_ViewPosition()
        Return Self
    End Method
    

    Method getX:Int()
        Return Self.allbinaryLayer_ViewPosition_t.getXP()
    End Method
    

    Method getY:Int()
        Return Self.allbinaryLayer_ViewPosition_t.getYP()
    End Method
    

    Method getZ:Int()
        Return Self.allbinaryLayer_ViewPosition_t.getZP()
    End Method
    

    Method getX2:Int()
        Return (Self.getX() + Self.allbinaryLayer_ViewPosition_t.getWidth())
    End Method
    

    Method getY2:Int()
        Return (Self.getY() + Self.allbinaryLayer_ViewPosition_t.getHeight())
    End Method
    

    Method getZ2:Int()
        Return Int((Long(Self.getZ()) + Self.allbinaryLayer_ViewPosition_t.getDepth()))
    End Method
    

    Method setAllbinaryLayer(allbinaryLayer_l:Object)
        Self.allbinaryLayer_ViewPosition_t = jcast_ViewPosition_allbinarylayer(allbinaryLayer_l)
    End Method
End Type

Type ViewPosition_S
    Global jinst:ViewPosition_S

    Function jc:ViewPosition_S()
        If jinst = Null Then
            jinst = New ViewPosition_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstanceD:ViewPosition()
        Return New ViewPosition.jinit_ViewPosition(0, 0, 0)
    End Function
End Type

Function jcast_ViewPosition_allbinarylayer:AllBinaryLayer(o:Object)
    Return AllBinaryLayer(o)
End Function

