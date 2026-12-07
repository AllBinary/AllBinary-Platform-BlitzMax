' Generated Code Do Not Modify
' package org.allbinary.media
' juses AllBinaryVibrationME AllBinaryNoVibration ResourceUtil Context Vibrator GameConfigurationCentral

Type AllBinaryVibration Extends AllBinaryVibrationME
    Field vibrator_AllBinaryVibration_t:Vibrator

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AllBinaryVibration()
        Self.vibrator_AllBinaryVibration_t = jcast_AllBinaryVibration_vibrator(ResourceUtil_S.getInstance().getContext().getSystemService(Context_S.jc().VIBRATOR_SERVICE))
    End Method
    

    Method jinit_AllBinaryVibration:AllBinaryVibration()
        Self.jinit_AllBinaryVibrationME()
        Self.jfields_AllBinaryVibration()
        Return Self
    End Method
    

    Method vibrate(duration:Int, type_:Int, volume:Int)
        Self.vibrator_AllBinaryVibration_t.vibrate(Long(duration))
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

Function jcast_AllBinaryVibration_vibrator:Vibrator(o:Object)
    Return Vibrator(o)
End Function

