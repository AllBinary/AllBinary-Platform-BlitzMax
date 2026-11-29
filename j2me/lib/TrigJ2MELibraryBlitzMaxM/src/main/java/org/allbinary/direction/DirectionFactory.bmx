' Generated Code Do Not Modify
' package org.allbinary.direction
' juses Direction CommonPhoneStrings StringMaker CommonSeps

Type DirectionFactory Extends JObject
    Field NAME:String
    Field LEFT:Direction
    Field RIGHT:Direction
    Field DOWN:Direction
    Field UP:Direction
    Field UP_LEFT:Direction
    Field UP_RIGHT:Direction
    Field DOWN_LEFT:Direction
    Field DOWN_RIGHT:Direction
    Field NOT_BORDERED_WITH:Direction
    Field NO_DIRECTION:Direction
    Field TOP:Direction
    Field BOTTOM:Direction
    Field ALL_DIRECTION:Direction

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DirectionFactory()
        Self.NAME = "DIRECTION"
        Self.LEFT = New Direction.jinit_Direction(CommonPhoneStrings_S.getInstance().LEFT, "WEST", 0, 1)
        Self.RIGHT = New Direction.jinit_Direction(CommonPhoneStrings_S.getInstance().RIGHT, "EAST", 1, 0)
        Self.DOWN = New Direction.jinit_Direction(CommonPhoneStrings_S.getInstance().DOWN, "SOUTH", 2, 0)
        Self.UP = New Direction.jinit_Direction(CommonPhoneStrings_S.getInstance().UP, "NORTH", 3, 0)
        Self.NOT_BORDERED_WITH = New Direction.jinit_Direction("NOT_BORDERED_WITH", "NOT_BORDERED_WITH", 8, 0)
        Self.NO_DIRECTION = New Direction.jinit_Direction("NO_DIRECTION", "NO_DIRECTION", 9, 0)
        Self.TOP = New Direction.jinit_Direction("TOP", "TOP", 10, 0)
        Self.BOTTOM = New Direction.jinit_Direction("BOTTOM", "BOTTOM", 11, 0)
        Self.ALL_DIRECTION = New Direction.jinit_Direction("ALL_DIRECTION", "ALL_DIRECTION", 12, 0)
    End Method
    

    Method jinit_DirectionFactory:DirectionFactory()
        Self.jfields_DirectionFactory()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        Self.UP_LEFT = New Direction.jinit_Direction("UP LEFT", stringBuffer.append(Self.UP.getOtherName()).append(commonSeps_l.SPACE).append(Self.LEFT.getOtherName()).toString(), 4, 0)
        stringBuffer.delete_(0, stringBuffer.length())
        Self.UP_RIGHT = New Direction.jinit_Direction("UP RIGHT", stringBuffer.append(Self.UP.getOtherName()).append(commonSeps_l.SPACE).append(Self.RIGHT.getOtherName()).toString(), 5, 0)
        stringBuffer.delete_(0, stringBuffer.length())
        Self.DOWN_LEFT = New Direction.jinit_Direction("DOWN LEFT", stringBuffer.append(Self.DOWN.getOtherName()).append(commonSeps_l.SPACE).append(Self.LEFT.getOtherName()).toString(), 6, 0)
        stringBuffer.delete_(0, stringBuffer.length())
        Self.DOWN_RIGHT = New Direction.jinit_Direction("DOWN RIGHT", stringBuffer.append(Self.DOWN.getOtherName()).append(commonSeps_l.SPACE).append(Self.RIGHT.getOtherName()).toString(), 7, 0)
        Return Self
    End Method
End Type

Type DirectionFactory_S
    Global jinst:DirectionFactory_S
    Field instance:DirectionFactory

    Function jc:DirectionFactory_S()
        If jinst = Null Then
            jinst = New DirectionFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New DirectionFactory.jinit_DirectionFactory()
    End Method
    

    Function getInstance:DirectionFactory()
        Return DirectionFactory_S.jc().instance
    End Function
End Type

