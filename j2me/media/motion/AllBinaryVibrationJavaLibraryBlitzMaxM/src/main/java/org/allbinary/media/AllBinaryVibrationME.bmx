' Generated Code Do Not Modify
' package org.allbinary.media
' juses

Type AllBinaryVibrationME Extends JObject

    Method jinit_AllBinaryVibrationME:AllBinaryVibrationME()
        Return Self
    End Method
    

    Method vibrate(duration:Int, type_:Int, volume:Int)
    End Method
End Type

Type AllBinaryVibrationME_S
    Global jinst:AllBinaryVibrationME_S

    Function jc:AllBinaryVibrationME_S()
        If jinst = Null Then
            jinst = New AllBinaryVibrationME_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

