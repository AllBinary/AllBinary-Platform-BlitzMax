' Generated Code Do Not Modify
' package org.allbinary.graphics.color
' juses BasicColorUtil StringMaker

Type BasicColor Extends JObject
    Field name_BasicColor:String
    Field value_BasicColor:Int
    Field redComponent_BasicColor:Float
    Field greenComponent_BasicColor:Float
    Field blueComponent_BasicColor:Float
    Field alphaComponent_BasicColor:Float
    Field red:Int
    Field green:Int
    Field blue:Int
    Field alpha:Int
    

    Method jinit_BasicColor:BasicColor(alphaValue:Int, value:Int, name:String)
        Self.name_BasicColor = name
        Local tempValue:Int = 0
        Local basicColorUtil_l:BasicColorUtil = BasicColorUtil_S.getInstance()
        If basicColorUtil_l.isAlpha Then
            If basicColorUtil_l.ffOpaque Then
                tempValue = alphaValue | value
            Else
                tempValue = $00000000 | value
            End If
        Else
            tempValue = value
        End If
        Local alphaInt:Int = ((tempValue Sar 24) & 255)
        Self.alpha = JR.toShort(Int(alphaInt))
        Self.alphaComponent_BasicColor = (Float(alphaInt)) / 255.0:Float
        Local redInt:Int = ((tempValue Sar 16) & 255)
        Self.red = JR.toShort(Int(redInt))
        Self.redComponent_BasicColor = (Float(redInt)) / 255.0:Float
        Local greenInt:Int = ((tempValue Sar 8) & 255)
        Self.green = JR.toShort(Int(greenInt))
        Self.greenComponent_BasicColor = (Float(greenInt)) / 255.0:Float
        Local blueInt:Int = ((tempValue) & 255)
        Self.blue = JR.toShort(Int(blueInt))
        Self.blueComponent_BasicColor = (Float(blueInt)) / 255.0:Float
        Self.value_BasicColor = tempValue
        Return Self
    End Method
    

    Method intValue:Int()
        Return Self.value_BasicColor
    End Method
    

    Method toInt:Int()
        Return Self.value_BasicColor
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("BasicColor: ")
        stringBuffer.append("Alpha: ")
        stringBuffer.appendshort(Self.alpha)
        stringBuffer.append(" Red: ")
        stringBuffer.appendshort(Self.red)
        stringBuffer.append(" Green: ")
        stringBuffer.appendshort(Self.green)
        stringBuffer.append(" Blue: ")
        stringBuffer.appendshort(Self.blue)
        stringBuffer.append(" Value: ")
        stringBuffer.appendint(Self.value_BasicColor)
        Return stringBuffer.toString()
    End Method
    

    Method getName:String()
        Return Self.name_BasicColor
    End Method
    

    Method getRedComponent:Float()
        Return Self.redComponent_BasicColor
    End Method
    

    Method getGreenComponent:Float()
        Return Self.greenComponent_BasicColor
    End Method
    

    Method getBlueComponent:Float()
        Return Self.blueComponent_BasicColor
    End Method
    

    Method getAlphaComponent:Float()
        Return Self.alphaComponent_BasicColor
    End Method
End Type

Type BasicColor_S
    Global jinst:BasicColor_S

    Function jc:BasicColor_S()
        If jinst = Null Then
            jinst = New BasicColor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

