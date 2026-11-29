' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses

Type ScreenCapture Extends JObject

    Method jinit_ScreenCapture:ScreenCapture()
        Return Self
    End Method
    

    Method saveFrame()
    End Method
    

    Method startRecording()
    End Method
    

    Method endRecording()
    End Method
End Type

Type ScreenCapture_S
    Global jinst:ScreenCapture_S

    Function jc:ScreenCapture_S()
        If jinst = Null Then
            jinst = New ScreenCapture_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

