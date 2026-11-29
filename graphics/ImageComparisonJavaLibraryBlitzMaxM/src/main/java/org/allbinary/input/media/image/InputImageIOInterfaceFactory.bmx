' Generated Code Do Not Modify
' package org.allbinary.input.media.image
' juses InputImageType Exception MotionRectanglesImageInputOutput ComparisonImageInputOutput CapturedImageInputOutput ImageIOInterface

Type InputImageIOInterfaceFactory Extends JObject
    

    Method jinit_InputImageIOInterfaceFactory:InputImageIOInterfaceFactory()
        Return Self
    End Method
End Type

Type InputImageIOInterfaceFactory_S
    Global jinst:InputImageIOInterfaceFactory_S

    Function jc:InputImageIOInterfaceFactory_S()
        If jinst = Null Then
            jinst = New InputImageIOInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:ImageIOInterface(imageType:InputImageType)
        If imageType = InputImageType_S.jc().CAPTURE Then
            Return New CapturedImageInputOutput.jinit_CapturedImageInputOutput()
        ElseIf imageType = InputImageType_S.jc().COMPARISON Then
            Return New ComparisonImageInputOutput.jinit_ComparisonImageInputOutput()
        ElseIf imageType = InputImageType_S.jc().MOTION Then
            Return New MotionRectanglesImageInputOutput.jinit_MotionRectanglesImageInputOutput()
        Else
            Throw New Exception.jinit_Exception("No ImageIOInterface for: " + imageType.toString())
        End If
        Return Null
    End Function
End Type

