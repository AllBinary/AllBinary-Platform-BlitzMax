' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money
' juses JLong StringValidationUtil JFloat StringMaker AbPathData CommonPhoneStrings StringUtil

Type Money Extends JObject
    Field units_Money:JLong
    Field DEFAULT_CURRENCY_Money:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Money()
        Self.DEFAULT_CURRENCY_Money = "USD"
    End Method
    

    Method jinit_Money:Money(money_l:Money)
        Self.jfields_Money()
        Self.units_Money = New JLong.jinit_JLong(money_l.getUnits())
        Return Self
    End Method
    

    Method jinit_Money:Money()
        Self.jfields_Money()
        Self.units_Money = New JLong.jinit_JLong(0)
        Return Self
    End Method
    

    Method jinit_Money:Money(usDollarStr:String)
        Self.jfields_Money()
        If (usDollarStr <> Null) And StringValidationUtil_S.getInstance().isNumber(usDollarStr) Then
            Self.units_Money = New JLong.jinit_JLong(Self.convertUsdToUnits(usDollarStr))
        End If
        Return Self
    End Method
    

    Method jinit_Money:Money(units:Long)
        Self.jfields_Money()
        Self.units_Money = New JLong.jinit_JLong(units)
        Return Self
    End Method
    

    Method isValid:Int()
        If ((Self.units_Money <> Null) And (Self.units_Money.longValue() > 0:Long)) And (Self.units_Money.longValue() < JLong_S.jc().MAX_VALUE) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method add(moreMoney:Money)
        Self.add(moreMoney.toString())
    End Method
    

    Method add(usDollarStr:String)
        Self.units_Money = New JLong.jinit_JLong(Self.units_Money.longValue() + Self.convertUsdToUnits(usDollarStr))
    End Method
    

    Method subtract(usDollarStr:String)
        Self.units_Money = New JLong.jinit_JLong(Self.units_Money.longValue() - Self.convertUsdToUnits(usDollarStr))
    End Method
    

    Method multiply(multiplier:JFloat)
        Self.units_Money = New JLong.jinit_JLong(New JFloat.jinit_JFloat(Float(Self.units_Money.longValue()) * multiplier.floatValue()).longValue())
    End Method
    

    Method multiply(multiplier:Int)
        Self.units_Money = New JLong.jinit_JLong(Self.units_Money.longValue() * Long(multiplier))
    End Method
    

    Method convertUnitsTo:String(currency:String)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        If (currency).Compare(Self.DEFAULT_CURRENCY_Money) = 0 Then
            Local dollar:Long = Self.units_Money.longValue() / 100:Long
            Local cents:Long = Self.units_Money.longValue() - (dollar * 100:Long)
            stringBuffer.append(New JLong.jinit_JLong(dollar).toString())
            stringBuffer.append(AbPathData_S.getInstance().EXTENSION_SEP)
            If cents < 10:Long Then
                stringBuffer.append(CommonPhoneStrings_S.getInstance().ZERO)
            End If
            stringBuffer.append(New JLong.jinit_JLong(cents).toString())
        End If
        Return stringBuffer.toString()
    End Method
    

    Method convertUsdToUnits:Long(usDollarStr:String)
        Local localUnit:Long = 0:Long
        Local index:Int = JR.indexOf(usDollarStr, AbPathData_S.getInstance().EXTENSION_SEP)
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Local dollarStr:String = stringUtil_l.EMPTY_STRING
        Local centsStr:String = stringUtil_l.EMPTY_STRING
        If index < 1 Then
            dollarStr = JR.newString(usDollarStr)
            centsStr = "00"
        Else
            dollarStr = JR.newString((usDollarStr)[0..index])
            centsStr = JR.newString((usDollarStr)[index + 1..])
        End If
        localUnit = New JLong.jinit_JLong(New JLong.jinit_JLong(dollarStr).longValue() * 100:Long).longValue()
        localUnit :+ New JLong.jinit_JLong(centsStr).longValue()
        Return localUnit
    End Method
    

    Method getUnits:Long()
        Return Self.units_Money.longValue()
    End Method
    

    Method getUnitsLong:JLong()
        Return Self.units_Money
    End Method
    

    Method toString:String()
        Return JR.newString(Self.convertUnitsTo(Self.DEFAULT_CURRENCY_Money))
    End Method
End Type

Type Money_S
    Global jinst:Money_S

    Function jc:Money_S()
        If jinst = Null Then
            jinst = New Money_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

