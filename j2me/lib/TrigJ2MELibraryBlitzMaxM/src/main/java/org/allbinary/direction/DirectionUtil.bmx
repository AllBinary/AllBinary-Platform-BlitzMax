' Generated Code Do Not Modify
' package org.allbinary.direction
' juses Angle AngleFactory DirectionFactory Direction

Type DirectionUtil Extends JObject
    Field directionArray_DirectionUtil:Angle[]
    Field directionArray2_DirectionUtil:Angle[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DirectionUtil()
        Self.directionArray_DirectionUtil = New Angle[10]
        Self.directionArray2_DirectionUtil = New Angle[10]
    End Method
    

    Method jinit_DirectionUtil:DirectionUtil()
        Self.jfields_DirectionUtil()
        Local angleFactory_l:AngleFactory = AngleFactory_S.getInstance()
        Local directionFactory_l:DirectionFactory = DirectionFactory_S.getInstance()
        JR.asetO(Self.directionArray_DirectionUtil, directionFactory_l.LEFT.getValue(), angleFactory_l.LEFT)
        JR.asetO(Self.directionArray_DirectionUtil, directionFactory_l.RIGHT.getValue(), angleFactory_l.RIGHT)
        JR.asetO(Self.directionArray_DirectionUtil, directionFactory_l.UP.getValue(), angleFactory_l.UP)
        JR.asetO(Self.directionArray_DirectionUtil, directionFactory_l.DOWN.getValue(), angleFactory_l.DOWN)
        JR.asetO(Self.directionArray2_DirectionUtil, directionFactory_l.LEFT.getValue(), angleFactory_l.LEFT)
        JR.asetO(Self.directionArray2_DirectionUtil, directionFactory_l.RIGHT.getValue(), angleFactory_l.RIGHT)
        JR.asetO(Self.directionArray2_DirectionUtil, directionFactory_l.UP.getValue(), angleFactory_l.UP)
        JR.asetO(Self.directionArray2_DirectionUtil, directionFactory_l.DOWN.getValue(), angleFactory_l.DOWN)
        Return Self
    End Method
    

    Method getAngle:Angle(direction_l:Direction)
        Return Angle(JR.agetO(Self.directionArray2_DirectionUtil, direction_l.getValue()))
    End Method
    

    Method getFrameAngle:Angle(direction_l:Direction)
        Return Angle(JR.agetO(Self.directionArray_DirectionUtil, direction_l.getValue()))
    End Method
End Type

Type DirectionUtil_S
    Global jinst:DirectionUtil_S
    Field instance:DirectionUtil

    Function jc:DirectionUtil_S()
        If jinst = Null Then
            jinst = New DirectionUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New DirectionUtil.jinit_DirectionUtil()
    End Method
    

    Function getInstance:DirectionUtil()
        Return DirectionUtil_S.jc().instance
    End Function
End Type

