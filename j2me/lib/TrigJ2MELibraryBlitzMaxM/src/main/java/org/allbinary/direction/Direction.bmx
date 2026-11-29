' Generated Code Do Not Modify
' package org.allbinary.direction
' juses StringMaker

Type Direction Extends JObject
    Field name_Direction:String
    Field otherName_Direction:String
    Field value_Direction:Int
    Field frameFactor_Direction:Int
    

    Method jinit_Direction:Direction(name:String, otherName:String, value:Int, frameFactor:Int)
        Self.name_Direction = name
        Self.otherName_Direction = otherName
        Self.value_Direction = value
        Self.frameFactor_Direction = frameFactor
        Direction_S.jc().directionArray[value] = Self
        Return Self
    End Method
    

    Method getValue:Int()
        Return Self.value_Direction
    End Method
    

    Method getFrameFactor:Int()
        Return Self.frameFactor_Direction
    End Method
    

    Method getOtherName:String()
        Return Self.otherName_Direction
    End Method
    

    Method getName:String()
        Return Self.name_Direction
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("Direction: ")
        stringBuffer.append(Self.getName())
        stringBuffer.append(" Or: ")
        stringBuffer.append(Self.getOtherName())
        stringBuffer.append(" Value: ")
        stringBuffer.appendint(Self.value_Direction)
        Return stringBuffer.toString()
    End Method
End Type

Type Direction_S
    Global jinst:Direction_S
    Field directionArray:Direction[]

    Function jc:Direction_S()
        If jinst = Null Then
            jinst = New Direction_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.directionArray = New Direction[13]
    End Method
    

    Function getInstance:Direction(direction_l:Int)
        Return Direction_S.jc().directionArray[direction_l]
    End Function
End Type

