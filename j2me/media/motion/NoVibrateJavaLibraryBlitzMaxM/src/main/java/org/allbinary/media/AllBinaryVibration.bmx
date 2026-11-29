' Generated Code Do Not Modify
' package org.allbinary.media
' juses AllBinaryVibrationME AllBinaryNoVibration GameConfigurationCentral

Type AllBinaryVibration Extends AllBinaryVibrationME
    

    Method jinit_AllBinaryVibration:AllBinaryVibration()
        Self.jinit_AllBinaryVibrationME()
        Return Self
    End Method
    

    Method vibrate(duration:Int, type_:Int, volume:Int)
    End Method
End Type

Type AllBinaryVibration_S
    Global jinst:AllBinaryVibration_S
    Field VIBRATION:AllBinaryVibrationME

    Function jc:AllBinaryVibration_S()
        If jinst = Null Then
            jinst = New AllBinaryVibration_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.VIBRATION = AllBinaryNoVibration_S.jc().NO_VIBRATION
    End Method
    

    Function getInstance:AllBinaryVibrationME()
        Return AllBinaryVibration_S.jc().VIBRATION
    End Function
    

    Function init()
        If GameConfigurationCentral_S.getInstance().VIBRATION.getValue().intValue() = 0 Then
            AllBinaryVibration_S.jc().VIBRATION = AllBinaryNoVibration_S.jc().NO_VIBRATION
        Else
            AllBinaryVibration_S.jc().VIBRATION = New AllBinaryVibration.jinit_AllBinaryVibration()
        End If
    End Function
End Type

