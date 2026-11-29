' Generated Code Do Not Modify
' package org.allbinary.media
' juses AllBinaryVibrationME

Type AllBinaryNoVibration Extends AllBinaryVibrationME

    Method jinit_AllBinaryNoVibration:AllBinaryNoVibration()
        Self.jinit_AllBinaryVibrationME()
        Return Self
    End Method
    

    Method vibrate(duration:Int, type_:Int, volume:Int)
    End Method
End Type

Type AllBinaryNoVibration_S
    Global jinst:AllBinaryNoVibration_S
    Field NO_VIBRATION:AllBinaryVibrationME

    Function jc:AllBinaryNoVibration_S()
        If jinst = Null Then
            jinst = New AllBinaryNoVibration_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NO_VIBRATION = New AllBinaryNoVibration.jinit_AllBinaryNoVibration()
    End Method
End Type

