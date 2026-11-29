' Generated Code Do Not Modify
' package org.allbinary.input
' juses AllBinarySensorListener LogUtil CommonStrings Exception ForcedLogUtil

Type AllBinarySensor Extends JObject Implements AllBinarySensorListener
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AllBinarySensor()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_AllBinarySensor:AllBinarySensor()
        Self.jfields_AllBinarySensor()
        Return Self
    End Method
    

    Method init()
    End Method
    

    Method update()
    End Method
    

    Method getId:Int()
        Return AllBinarySensor_S.getMax()
    End Method
    

    Method shutdown()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "shutdown")
    End Method
    

    Method onSensorChange()
        ForcedLogUtil_S.log(Self.commonStrings_t.NOT_IMPLEMENTED, Self)
    End Method
End Type

Type AllBinarySensor_S
    Global jinst:AllBinarySensor_S
    Field NULL_ALLBINARY_SENSOR:AllBinarySensor
    Field max:Int

    Function jc:AllBinarySensor_S()
        If jinst = Null Then
            jinst = New AllBinarySensor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_ALLBINARY_SENSOR = New AllBinarySensor.jinit_AllBinarySensor()
        Self.max = 100
    End Method
    

    Function setMax(max:Int)
        AllBinarySensor_S.jc().max = max
    End Function
    

    Function getMax:Int()
        Return AllBinarySensor_S.jc().max
    End Function
End Type

